#!/usr/bin/env python3
"""Resolve a deterministic, safe canonical repository key for out-of-repo surfaces.

Computes the canonical `<repo-key>` under `~/.manifest-dev/projects/<repo-key>/`:
- Git repository with a network remote (`origin`, else first sorted remote):
  hashless normalized `<host>/<path>` (unifying SCP, `ssh://`, `https://`, `git://`;
  stripping credentials, default ports, trailing `/` and `.git`; preserving non-default
  ports as `<host>_<port>` and nested subgroups).
- Git repository with a local filesystem remote (`file://...` or path):
  `_local/<slug>-<sha256[:12]>` keyed on the resolved remote path.
- Local-only git repository (no remote):
  `_local/<slug>-<sha256[:12]>` keyed on `realpath(git rev-parse --git-common-dir)` so
  linked worktrees share the exact same key.
- Non-git directory:
  `_local/<slug>-<sha256[:12]>` keyed on `realpath(directory)`.

Stdlib-only Python 3.10+. Exits non-zero with an actionable stderr message on invalid
paths or unsafe remote URLs.
"""

from __future__ import annotations

import argparse
import hashlib
import ipaddress
import json
import os
import re
import subprocess
import sys
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Literal
from urllib.parse import unquote, urlsplit

DEFAULT_PORTS: dict[str, int] = {
    "http": 80,
    "https": 443,
    "ssh": 22,
    "git+ssh": 22,
    "git+https": 443,
    "git": 9418,
}

SUPPORTED_SCHEMES = frozenset(DEFAULT_PORTS)
CONTROL_CHARS = re.compile(r"[\x00-\x1f\x7f]")
HOST_RE = re.compile(r"^[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?$")
IPV6_TOKEN_RE = re.compile(r"^ipv6_[0-9a-f_]+$")
SEGMENT_RE = re.compile(r"^[a-z0-9._~+%-]+$")
SCP_HOST_PATH_RE = re.compile(r"^(?P<host>\[[^\]]+\]|[^:/\s]+):(?P<path>.+)$")
WINDOWS_DRIVE_RE = re.compile(r"^[A-Za-z]:[\\/]")

RepoKeySource = Literal["remote", "local-remote", "local-git", "local-dir"]


@dataclass(frozen=True)
class RepoKeyResult:
    repo_key: str
    source: RepoKeySource
    remote_name: str | None
    identity: str
    store_dir: str
    mode_file: str
    legacy_store_dir: str | None


def _slugify(raw: str) -> str:
    slug = re.sub(r"[^a-z0-9]+", "-", raw.lower()).strip("-")
    return slug[:40] if slug else "repo"


def make_local_key(canonical_path: Path, label: str | None = None) -> str:
    resolved = canonical_path.resolve()
    if label is None:
        if resolved.name == ".git":
            label = resolved.parent.name
        else:
            label = resolved.name.removesuffix(".git")
    slug = _slugify(label)
    digest = hashlib.sha256(resolved.as_posix().encode("utf-8")).hexdigest()[:12]
    return f"_local/{slug}-{digest}"


def _validate_host(host: str, port: int | None, scheme: str) -> str:
    cleaned = host.strip().lower()
    if cleaned.startswith("[") and cleaned.endswith("]"):
        cleaned = cleaned[1:-1]
    cleaned = cleaned.rstrip(".")
    if not cleaned or cleaned == "_local" or CONTROL_CHARS.search(cleaned):
        raise ValueError(f"invalid remote host: {host!r}")
    host_token: str
    if ":" in cleaned:
        if "%" in cleaned:
            raise ValueError(f"unsafe remote host: {host!r}")
        try:
            addr = ipaddress.ip_address(cleaned)
        except ValueError as exc:
            raise ValueError(f"unsafe remote host: {host!r}") from exc
        if isinstance(addr, ipaddress.IPv6Address) and addr.scope_id is not None:
            raise ValueError(f"unsafe remote host: {host!r}")
        host_token = "ipv6_" + addr.compressed.replace(":", "_")
        if not IPV6_TOKEN_RE.fullmatch(host_token):
            raise ValueError(f"unsafe remote host: {host!r}")
    else:
        if ".." in cleaned or not HOST_RE.match(cleaned):
            raise ValueError(f"unsafe remote host: {host!r}")
        host_token = cleaned
    if port is not None and port != DEFAULT_PORTS.get(scheme):
        if port <= 0 or port > 65535:
            raise ValueError(f"invalid remote port: {port!r}")
        return f"{host_token}_{port}"
    return host_token


def _redact_url(raw: str) -> str:
    """Strip embedded userinfo credentials and query/fragment tokens before logging errors."""
    no_query = re.split(r"[?#]", raw, maxsplit=1)[0]
    if "://" in no_query:
        scheme, rest = no_query.split("://", 1)
        authority, sep, path = rest.partition("/")
        if "@" in authority:
            _, host_part = authority.rsplit("@", 1)
            authority = f"<redacted>@{host_part}"
        return f"{scheme}://{authority}{sep}{path}"
    prefix, sep, rest = no_query.partition("/")
    if "@" in prefix:
        _, host_part = prefix.rsplit("@", 1)
        return f"<redacted>@{host_part}{sep}{rest}"
    return no_query


def _parse_scp(url: str) -> tuple[str, str] | None:
    """Parse SCP-style `[user@]host:path` without backtracking across `@` credentials."""
    if "://" in url or WINDOWS_DRIVE_RE.match(url):
        return None
    if url.startswith(("/", "./", "../", "~")):
        return None
    prefix, _, _ = url.partition("/")
    if "@" in prefix:
        at_idx = prefix.rfind("@")
        remainder = url[at_idx + 1 :]
        match = SCP_HOST_PATH_RE.match(remainder)
        if not match:
            raise ValueError(f"unrecognized remote URL: {_redact_url(url)!r}")
        return match.group("host"), match.group("path")
    match = SCP_HOST_PATH_RE.match(url)
    if match:
        return match.group("host"), match.group("path")
    return None


def _validate_path_segments(raw_path: str) -> list[str]:
    stripped_query = re.split(r"[?#]", raw_path, maxsplit=1)[0]
    safe_display = _redact_url(stripped_query)
    decoded = unquote(stripped_query)
    if CONTROL_CHARS.search(decoded) or "\\" in decoded:
        raise ValueError(f"unsafe characters in remote path: {safe_display!r}")
    trimmed = decoded.strip("/")
    if trimmed.lower().endswith(".git"):
        trimmed = trimmed[:-4].rstrip("/")
    if not trimmed:
        raise ValueError(f"empty remote repository path: {safe_display!r}")
    segments: list[str] = []
    for part in trimmed.split("/"):
        if not part or part in (".", ".."):
            raise ValueError(f"unsafe remote path segment {part!r} in {safe_display!r}")
        # Encode literal spaces (e.g., Azure DevOps projects like "My%20Project") after
        # checking unquoted traversal segments so paths remain shell-safe and distinct from `-`.
        seg = part.lower().replace(" ", "%20")
        if not SEGMENT_RE.match(seg):
            safe_part = "<redacted>" if "@" in part else repr(part)
            raise ValueError(
                f"unsafe remote path segment {safe_part} in {safe_display!r}"
            )
        segments.append(seg)
    return segments


def is_local_remote(raw_url: str) -> Path | None:
    """Return a Path when `raw_url` names a local filesystem remote, else None."""
    url = raw_url.strip()
    if not url:
        raise ValueError("empty remote URL")
    if CONTROL_CHARS.search(url):
        raise ValueError(f"control characters in remote URL: {_redact_url(raw_url)!r}")
    if url.lower().startswith("file://"):
        parsed = urlsplit(url)
        if parsed.netloc and parsed.netloc.lower() != "localhost":
            raise ValueError(
                f"unsupported remote file host in {_redact_url(raw_url)!r}"
            )
        decoded_path = unquote(parsed.path)
        if not decoded_path.strip() or CONTROL_CHARS.search(decoded_path):
            raise ValueError(
                f"unsafe or empty remote file path in {_redact_url(raw_url)!r}"
            )
        return Path(decoded_path)
    if WINDOWS_DRIVE_RE.match(url):
        return Path(url)
    if "://" not in url and _parse_scp(url) is None:
        return Path(url)
    return None


def _parse_remote(raw_url: str) -> str | Path:
    """Parse a git remote URL once into either a normalized network key or local Path."""
    url = raw_url.strip()
    if not url:
        raise ValueError("empty remote URL")
    if CONTROL_CHARS.search(url):
        raise ValueError(f"control characters in remote URL: {_redact_url(raw_url)!r}")
    local_path = is_local_remote(url)
    if local_path is not None:
        return local_path

    if "://" in url:
        parsed = urlsplit(url)
        scheme = parsed.scheme.lower()
        if scheme not in SUPPORTED_SCHEMES:
            raise ValueError(f"unsupported remote URL scheme: {scheme!r}")
        if not parsed.hostname:
            raise ValueError(f"missing host in remote URL: {_redact_url(raw_url)!r}")
        try:
            port = parsed.port
        except ValueError:
            raise ValueError("invalid remote port") from None
        host_seg = _validate_host(parsed.hostname, port, scheme)
        segments = _validate_path_segments(parsed.path)
        return f"{host_seg}/{'/'.join(segments)}"

    scp = _parse_scp(url)
    if scp is not None:
        host, path = scp
        host_seg = _validate_host(host, None, "ssh")
        segments = _validate_path_segments(path)
        return f"{host_seg}/{'/'.join(segments)}"

    raise ValueError(f"unrecognized remote URL: {_redact_url(raw_url)!r}")


def normalize_remote_url(raw_url: str) -> str | None:
    """Normalize a git remote URL to `<host>/<path>`, or None for local paths.

    Raises ValueError for malformed or unsafe remote URLs (e.g. path traversal).
    """
    parsed = _parse_remote(raw_url)
    return parsed if isinstance(parsed, str) else None


def _run_git(target: Path, *args: str) -> subprocess.CompletedProcess[str]:
    env = {**os.environ, "LC_ALL": "C"}
    try:
        return subprocess.run(
            ["git", "-C", str(target), *args],
            capture_output=True,
            text=True,
            env=env,
            check=False,
        )
    except FileNotFoundError:
        return subprocess.CompletedProcess(
            args=["git", *args],
            returncode=127,
            stdout="",
            stderr="git executable not found",
        )


def _has_git_marker(path: Path) -> bool:
    return any((parent / ".git").exists() for parent in (path, *path.parents))


def _is_populated_store(path: Path | None) -> bool:
    return path is not None and path.is_dir() and any(path.iterdir())


def _ensure_within_store(store_root: Path, repo_key: str) -> Path:
    root_resolved = store_root.resolve()
    candidate = (root_resolved / repo_key).resolve()
    if candidate == root_resolved or not candidate.is_relative_to(root_resolved):
        raise ValueError(f"resolved store path escapes store root: {repo_key!r}")
    return candidate


def resolve_repo_key(target: Path, store_root: Path | None = None) -> RepoKeyResult:
    if not target.exists():
        raise FileNotFoundError(f"path does not exist: {target}")
    if not target.is_dir():
        raise NotADirectoryError(f"path is not a directory: {target}")

    resolved_target = target.resolve()
    root = (
        store_root.expanduser()
        if store_root is not None
        else Path.home() / ".manifest-dev" / "projects"
    )

    git_common = _run_git(resolved_target, "rev-parse", "--git-common-dir")
    if git_common.returncode != 0:
        if (
            git_common.returncode == 128
            and "not a git repository" in git_common.stderr.lower()
            and not _has_git_marker(resolved_target)
        ):
            local_key = make_local_key(resolved_target)
            store_dir = _ensure_within_store(root, local_key)
            return RepoKeyResult(
                repo_key=local_key,
                source="local-dir",
                remote_name=None,
                identity=resolved_target.as_posix(),
                store_dir=str(store_dir),
                mode_file=str(store_dir / "mode.md"),
                legacy_store_dir=None,
            )
        raise RuntimeError(
            f"git rev-parse failed for {resolved_target}: {git_common.stderr.strip()}"
        )

    raw_common = git_common.stdout.strip()
    common_path = Path(raw_common)
    if not common_path.is_absolute():
        common_path = (resolved_target / common_path).resolve()
    else:
        common_path = common_path.resolve()

    local_git_key = make_local_key(common_path)
    local_git_store = _ensure_within_store(root, local_git_key)
    pre_git_store: Path | None = None
    if common_path.name == ".git":
        pre_git_key = make_local_key(common_path.parent)
        pre_git_store = _ensure_within_store(root, pre_git_key)

    remotes_proc = _run_git(resolved_target, "remote")
    if remotes_proc.returncode != 0:
        raise RuntimeError(
            f"git remote failed for {resolved_target}: {remotes_proc.stderr.strip()}"
        )
    raw_remotes = [
        line.strip() for line in remotes_proc.stdout.splitlines() if line.strip()
    ]
    # Ignore dangling remotes configured with fetch/push specs but no `remote.<name>.url`
    # (git remote get-url otherwise echoes the literal remote name).
    remotes: list[str] = []
    for name in raw_remotes:
        cfg = _run_git(resolved_target, "config", "--get", f"remote.{name}.url")
        if cfg.returncode == 0:
            remotes.append(name)
        elif cfg.returncode != 1:
            raise RuntimeError(
                f"git config failed for remote {name!r}: {cfg.stderr.strip()}"
            )

    if not remotes:
        legacy = (
            str(pre_git_store)
            if _is_populated_store(pre_git_store) and pre_git_store != local_git_store
            else None
        )
        return RepoKeyResult(
            repo_key=local_git_key,
            source="local-git",
            remote_name=None,
            identity=common_path.as_posix(),
            store_dir=str(local_git_store),
            mode_file=str(local_git_store / "mode.md"),
            legacy_store_dir=legacy,
        )

    chosen_remote = "origin" if "origin" in remotes else sorted(remotes)[0]
    url_proc = _run_git(resolved_target, "remote", "get-url", "--", chosen_remote)
    if url_proc.returncode != 0 or not url_proc.stdout.strip():
        raise RuntimeError(
            f"failed to read URL for git remote {chosen_remote!r}: {url_proc.stderr.strip()}"
        )
    raw_url = url_proc.stdout.strip()

    def _find_legacy(target_store: Path) -> str | None:
        candidates = [
            c
            for c in (local_git_store, pre_git_store)
            if c is not None and c != target_store
        ]
        # Prefer a candidate carrying an active mode.md so an empty or partial sibling
        # directory never shadows a user's zero-repo-writes opt-out.
        for candidate in candidates:
            if (candidate / "mode.md").is_file():
                return str(candidate)
        for candidate in candidates:
            if _is_populated_store(candidate):
                return str(candidate)
        return None

    parsed_remote = _parse_remote(raw_url)
    if isinstance(parsed_remote, str):
        store_dir = _ensure_within_store(root, parsed_remote)
        return RepoKeyResult(
            repo_key=parsed_remote,
            source="remote",
            remote_name=chosen_remote,
            identity=parsed_remote,
            store_dir=str(store_dir),
            mode_file=str(store_dir / "mode.md"),
            legacy_store_dir=_find_legacy(store_dir),
        )

    local_remote = parsed_remote
    if not local_remote.is_absolute():
        toplevel = _run_git(resolved_target, "rev-parse", "--show-toplevel")
        base_dir = (
            Path(toplevel.stdout.strip()).resolve()
            if toplevel.returncode == 0 and toplevel.stdout.strip()
            else resolved_target
        )
        local_remote = (base_dir / local_remote).resolve()
    else:
        local_remote = local_remote.resolve()
    remote_local_key = make_local_key(local_remote)
    store_dir = _ensure_within_store(root, remote_local_key)
    return RepoKeyResult(
        repo_key=remote_local_key,
        source="local-remote",
        remote_name=chosen_remote,
        identity=local_remote.as_posix(),
        store_dir=str(store_dir),
        mode_file=str(store_dir / "mode.md"),
        legacy_store_dir=_find_legacy(store_dir),
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Resolve the canonical ~/.manifest-dev/projects/<repo-key> for a path."
    )
    parser.add_argument(
        "path",
        nargs="?",
        default=".",
        help="Repository or directory path (default: current directory).",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit full JSON metadata instead of just the repo key.",
    )
    parser.add_argument(
        "--store-root",
        type=Path,
        default=None,
        help="Override store root (default: ~/.manifest-dev/projects).",
    )
    args = parser.parse_args(argv)

    try:
        result = resolve_repo_key(Path(args.path), store_root=args.store_root)
    except (OSError, ValueError, RuntimeError) as exc:
        print(f"repo-key.py: error: {exc}", file=sys.stderr)
        return 2

    if args.json:
        print(json.dumps(asdict(result), indent=2))
    else:
        print(result.repo_key)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
