"""Tests for setup-project/scripts/repo-key.py canonical repository key resolution.

Holds docs/adr/20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key.md.
"""

from __future__ import annotations

import importlib.util
import json
import os
import subprocess
import sys
from pathlib import Path
from types import ModuleType

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
SCRIPT = (
    REPO_ROOT
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
    / "setup-project"
    / "scripts"
    / "repo-key.py"
)


def _load_module() -> ModuleType:
    spec = importlib.util.spec_from_file_location("repo_key_script", SCRIPT)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    sys.modules["repo_key_script"] = mod
    previous = sys.dont_write_bytecode
    sys.dont_write_bytecode = True
    try:
        spec.loader.exec_module(mod)
    finally:
        sys.dont_write_bytecode = previous
    return mod


MOD = _load_module()


def _git(cwd: Path, *args: str) -> None:
    proc = subprocess.run(
        ["git", "-C", str(cwd), *args],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc.returncode == 0, f"git {args} failed: {proc.stderr}"


def _run_cli(
    *args: str, cwd: Path | None = None, env: dict[str, str] | None = None
) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-B", str(SCRIPT), *args],
        cwd=str(cwd) if cwd else None,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )


@pytest.mark.parametrize(
    ("raw_url", "expected"),
    [
        ("git@github.com:Acme/Payments.git", "github.com/acme/payments"),
        ("git@github.com:Acme/Payments", "github.com/acme/payments"),
        ("git@github.com:/Acme/Payments.git/", "github.com/acme/payments"),
        ("ssh://git@github.com/Acme/Payments.git", "github.com/acme/payments"),
        ("ssh://git@github.com:22/Acme/Payments.git", "github.com/acme/payments"),
        ("https://github.com/Acme/Payments.git", "github.com/acme/payments"),
        ("https://github.com:443/Acme/Payments/", "github.com/acme/payments"),
        (
            "https://user:ghp_secretToken123@github.com/Acme/Payments.git",
            "github.com/acme/payments",
        ),
        (
            "https://oauth2:secret@github.com/Acme/Payments.git?token=abc#main",
            "github.com/acme/payments",
        ),
        ("git://github.com/Acme/Payments.git", "github.com/acme/payments"),
        ("git://github.com:9418/Acme/Payments.git", "github.com/acme/payments"),
        (
            "https://gitlab.example.com/Org/Team/Subgroup/Service.git",
            "gitlab.example.com/org/team/subgroup/service",
        ),
        (
            "ssh://git@gitlab.example.com:2222/Org/Team/Service.git",
            "gitlab.example.com_2222/org/team/service",
        ),
        (
            "http://git.internal:8080/Team/App.git",
            "git.internal_8080/team/app",
        ),
        ("https://github.com/acme/.github.git", "github.com/acme/.github"),
        (
            "https://dev.azure.com/myorg/My%20Project/_git/my-repo",
            "dev.azure.com/myorg/my%20project/_git/my-repo",
        ),
        ("https://git.sr.ht/~alice/my-repo", "git.sr.ht/~alice/my-repo"),
        ("git@git.sr.ht:~alice/my-repo", "git.sr.ht/~alice/my-repo"),
        ("https://gitlab.com/org/c++/engine.git", "gitlab.com/org/c++/engine"),
        (
            "ssh://git@[2001:db8::1]:2222/acme/payments.git",
            "ipv6_2001_db8__1_2222/acme/payments",
        ),
        (
            "git@github.com:acme/payments.git?ref=main#head",
            "github.com/acme/payments",
        ),
    ],
)
def test_normalize_remote_url_unifies_equivalent_forms(
    raw_url: str, expected: str
) -> None:
    assert MOD.normalize_remote_url(raw_url) == expected
    assert "secret" not in expected
    assert "ghp_" not in expected


@pytest.mark.parametrize(
    "local_url",
    [
        "/srv/repos/payments.git",
        "../bare.git",
        "./local-bare.git",
        "file:///tmp/bare.git",
        "file://localhost/tmp/bare.git",
    ],
)
def test_normalize_remote_url_returns_none_for_local_paths(local_url: str) -> None:
    assert MOD.normalize_remote_url(local_url) is None


@pytest.mark.parametrize(
    "unsafe_url",
    [
        "https://github.com/acme/../../etc/passwd",
        "https://github.com/acme/%2e%2e/escape",
        "git@github.com:../../escape",
        "https://github.com/acme/repo\x00evil",
        "https://github.com/acme/repo\nevil",
        "https://github.com/acme/back\\slash",
        "https://_local/acme/repo",
        "https://github.com/",
        "ftp://github.com/acme/repo",
        "https://github.com:notaport/acme/repo",
        "",
    ],
)
def test_normalize_remote_url_rejects_unsafe_or_malformed_urls(unsafe_url: str) -> None:
    with pytest.raises(ValueError):
        MOD.normalize_remote_url(unsafe_url)


def test_remote_repo_worktrees_and_subdirectory_share_one_key(tmp_path: Path) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "acme-payments"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(repo, "config", "user.email", "dev@example.com")
    _git(repo, "config", "user.name", "Dev")
    (repo / "README.md").write_text("hi\n", encoding="utf-8")
    _git(repo, "add", "README.md")
    _git(repo, "commit", "-m", "init")
    _git(repo, "remote", "add", "origin", "git@github.com:Acme/Payments.git")

    sub = repo / "packages" / "api"
    sub.mkdir(parents=True)

    wt = tmp_path / "wt-feature"
    _git(repo, "worktree", "add", "-b", "feat/x", str(wt))

    r_root = MOD.resolve_repo_key(repo, store_root=store)
    r_sub = MOD.resolve_repo_key(sub, store_root=store)
    r_wt = MOD.resolve_repo_key(wt, store_root=store)

    assert r_root.repo_key == "github.com/acme/payments"
    assert r_root.source == "remote"
    assert r_root.remote_name == "origin"
    assert r_sub.repo_key == r_root.repo_key
    assert r_wt.repo_key == r_root.repo_key
    assert r_wt.store_dir == r_root.store_dir


def test_non_origin_remote_uses_first_sorted_remote(tmp_path: Path) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "repo"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(repo, "remote", "add", "upstream", "https://github.com/acme/core.git")
    _git(repo, "remote", "add", "alpha", "https://github.com/acme/alpha.git")

    res = MOD.resolve_repo_key(repo, store_root=store)
    assert res.remote_name == "alpha"
    assert res.repo_key == "github.com/acme/alpha"


def test_local_only_git_repo_and_linked_worktree_share_local_key(
    tmp_path: Path,
) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "Payments_Repo"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(repo, "config", "user.email", "dev@example.com")
    _git(repo, "config", "user.name", "Dev")
    (repo / "a.txt").write_text("x\n", encoding="utf-8")
    _git(repo, "add", "a.txt")
    _git(repo, "commit", "-m", "init")

    wt = tmp_path / "other-worktree-name"
    _git(repo, "worktree", "add", "-b", "wt", str(wt))

    r_main = MOD.resolve_repo_key(repo, store_root=store)
    r_wt = MOD.resolve_repo_key(wt, store_root=store)

    assert r_main.source == "local-git"
    assert r_main.repo_key.startswith("_local/payments-repo-")
    assert r_main.repo_key == r_wt.repo_key
    assert r_main.store_dir == r_wt.store_dir


def test_legacy_local_store_detected_when_remote_added_later(tmp_path: Path) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "team-app"
    repo.mkdir()
    _git(repo, "init", "-b", "main")

    before = MOD.resolve_repo_key(repo, store_root=store)
    Path(before.store_dir).mkdir(parents=True)
    Path(before.mode_file).write_text("surfaces-mode: private\n", encoding="utf-8")

    _git(repo, "remote", "add", "origin", "https://github.com/acme/team-app.git")
    after = MOD.resolve_repo_key(repo, store_root=store)

    assert after.repo_key == "github.com/acme/team-app"
    assert after.legacy_store_dir == before.store_dir


def test_local_bare_remote_clones_and_relative_remote_in_subdir_match(
    tmp_path: Path,
) -> None:
    store = tmp_path / "store"
    bare = tmp_path / "origin-bare.git"
    bare.mkdir()
    _git(bare, "init", "--bare")

    clone_a = tmp_path / "clone-a"
    clone_b = tmp_path / "clone-b"
    _git(tmp_path, "clone", str(bare), str(clone_a))
    _git(tmp_path, "clone", str(bare), str(clone_b))
    _git(clone_b, "remote", "set-url", "origin", "../origin-bare.git")
    sub_b = clone_b / "nested" / "dir"
    sub_b.mkdir(parents=True)

    ra = MOD.resolve_repo_key(clone_a, store_root=store)
    rb = MOD.resolve_repo_key(sub_b, store_root=store)

    assert ra.source == "local-remote"
    assert ra.repo_key.startswith("_local/origin-bare-")
    assert ra.repo_key == rb.repo_key


def test_non_git_directory_gets_local_dir_key(tmp_path: Path) -> None:
    store = tmp_path / "store"
    folder = tmp_path / "Notes Folder"
    folder.mkdir()

    res = MOD.resolve_repo_key(folder, store_root=store)
    assert res.source == "local-dir"
    assert res.remote_name is None
    assert res.repo_key.startswith("_local/notes-folder-")
    assert Path(res.store_dir).resolve().is_relative_to(store.resolve())


def test_cli_outputs_plain_and_json_and_errors_cleanly(tmp_path: Path) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "demo"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(
        repo,
        "remote",
        "add",
        "origin",
        "https://tok:ghp_secret@github.com/Acme/Demo.git",
    )

    plain = _run_cli(str(repo), "--store-root", str(store))
    assert plain.returncode == 0, plain.stderr
    assert plain.stdout.strip() == "github.com/acme/demo"

    as_json = _run_cli(str(repo), "--json", "--store-root", str(store))
    assert as_json.returncode == 0, as_json.stderr
    data = json.loads(as_json.stdout)
    assert data["repo_key"] == "github.com/acme/demo"
    assert data["mode_file"].endswith("/github.com/acme/demo/mode.md")
    assert "ghp_secret" not in as_json.stdout

    missing = _run_cli(str(tmp_path / "does-not-exist"), "--store-root", str(store))
    assert missing.returncode != 0
    assert "does not exist" in missing.stderr

    file_arg = repo / "plain.txt"
    file_arg.write_text("hi\n", encoding="utf-8")
    not_dir = _run_cli(str(file_arg), "--store-root", str(store))
    assert not_dir.returncode != 0
    assert "not a directory" in not_dir.stderr


def test_dangling_remote_without_url_falls_back_to_local_git(tmp_path: Path) -> None:
    store = tmp_path / "store"
    repo = tmp_path / "dangling"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(repo, "config", "remote.origin.fetch", "+refs/heads/*:refs/remotes/origin/*")

    res = MOD.resolve_repo_key(repo, store_root=store)
    assert res.source == "local-git"
    assert res.remote_name is None
    assert res.repo_key.startswith("_local/dangling-")


def test_non_git_folder_migrating_to_git_init_reports_legacy_store(
    tmp_path: Path,
) -> None:
    store = tmp_path / "store"
    folder = tmp_path / "graduating-app"
    folder.mkdir()

    before = MOD.resolve_repo_key(folder, store_root=store)
    assert before.source == "local-dir"
    Path(before.store_dir).mkdir(parents=True)
    Path(before.mode_file).write_text("surfaces-mode: private\n", encoding="utf-8")

    _git(folder, "init", "-b", "main")
    after = MOD.resolve_repo_key(folder, store_root=store)
    assert after.source == "local-git"
    assert after.legacy_store_dir == before.store_dir


@pytest.mark.parametrize(
    ("bad_url", "secret"),
    [
        ("https://user:ghp_SECRET123@/acme/repo", "ghp_SECRET123"),
        ("https://user:ghp_SECRET123@github.com/acme/\nrepo", "ghp_SECRET123"),
        ("git@github.com:acme/../../etc?token=ghp_SECRET456", "ghp_SECRET456"),
        ("user:ghp_SECRET654@github.com:acme/../../etc", "ghp_SECRET654"),
        ("file://user:ghp_SECRET789@otherhost/acme/repo", "ghp_SECRET789"),
        ("https://user:ghp_SECRET999@github.com/?token=tok_SECRET000", "ghp_SECRET999"),
        ("https://user:ghp_SECRET999@github.com/?token=tok_SECRET000", "tok_SECRET000"),
        ("user:ghp_SECRET2@github.com:acme/repo\x00", "ghp_SECRET2"),
        ("user:ghp_SECRET3@github.com/acme/repo.git", "ghp_SECRET3"),
        ("user:ghp_SECRET4@bad host:acme/repo.git", "ghp_SECRET4"),
        ("https://user:ghp_SECRET6/acme/repo.git", "ghp_SECRET6"),
    ],
)
def test_error_messages_redact_embedded_credentials_and_query_tokens(
    bad_url: str, secret: str
) -> None:
    with pytest.raises(ValueError) as exc_info:
        MOD.normalize_remote_url(bad_url)
    assert secret not in str(exc_info.value)


@pytest.mark.parametrize(
    "bad_url",
    [
        "git@[fe80::1%eth0]:acme/repo.git",
        "git@[fe80::1%$(id)]:acme/repo.git",
        "git@[fe80::1%a\\b]:acme/repo.git",
        "https://[fe80::1%25$(id)]/acme/repo.git",
        "file://",
        "file://localhost",
        "file:///tmp/repo%0asurfaces-mode:%20private",
        "file:///tmp/repo%00evil",
    ],
)
def test_rejects_ipv6_scope_ids_and_unsafe_or_empty_file_urls(bad_url: str) -> None:
    with pytest.raises(ValueError):
        MOD.normalize_remote_url(bad_url)


def test_empty_legacy_dir_is_ignored_and_does_not_shadow_populated_pre_git_store(
    tmp_path: Path,
) -> None:
    store = tmp_path / "store"
    folder = tmp_path / "ledger"
    folder.mkdir()

    pre_git = MOD.resolve_repo_key(folder, store_root=store)
    Path(pre_git.store_dir).mkdir(parents=True)
    Path(pre_git.mode_file).write_text(
        "surfaces-mode: no-repo-writes\n", encoding="utf-8"
    )

    _git(folder, "init", "-b", "main")
    local_git = MOD.resolve_repo_key(folder, store_root=store)
    # Create an empty local_git_store directory (e.g. from an interrupted migration).
    Path(local_git.store_dir).mkdir(parents=True)

    _git(folder, "remote", "add", "origin", "https://github.com/acme/ledger.git")
    with_remote = MOD.resolve_repo_key(folder, store_root=store)
    assert with_remote.legacy_store_dir == pre_git.store_dir

    # Once pre_git_store is emptied too, neither empty directory is reported as legacy.
    Path(pre_git.mode_file).unlink()
    after_cleanup = MOD.resolve_repo_key(folder, store_root=store)
    assert after_cleanup.legacy_store_dir is None


def test_broken_git_marker_and_missing_git_fail_loud_instead_of_falling_back_to_local_dir(
    tmp_path: Path,
) -> None:
    store = tmp_path / "store"
    broken_wt = tmp_path / "broken-worktree"
    broken_wt.mkdir()
    (broken_wt / ".git").write_text(
        "gitdir: /nonexistent/worktree/gitdir\n", encoding="utf-8"
    )

    with pytest.raises(RuntimeError):
        MOD.resolve_repo_key(broken_wt, store_root=store)

    cli = _run_cli(str(broken_wt), "--store-root", str(store))
    assert cli.returncode == 2
    assert "repo-key.py: error:" in cli.stderr

    # Missing git executable in PATH must fail loud rather than silently returning local-dir.
    no_git_env = {"HOME": str(tmp_path), "PATH": ""}
    no_git = _run_cli(str(tmp_path), "--store-root", str(store), env=no_git_env)
    assert no_git.returncode == 2
    assert "repo-key.py: error:" in no_git.stderr


def test_cli_handles_os_errors_cleanly_without_traceback(tmp_path: Path) -> None:
    store = tmp_path / "store"
    too_long = "a" * 5000
    res = _run_cli(too_long, "--store-root", str(store))
    assert res.returncode == 2
    assert "repo-key.py: error:" in res.stderr
    assert "Traceback" not in res.stderr


def test_cli_default_cwd_home_override_and_redacted_stderr(tmp_path: Path) -> None:
    fake_home = tmp_path / "home"
    fake_home.mkdir()
    repo = tmp_path / "app"
    repo.mkdir()
    _git(repo, "init", "-b", "main")
    _git(repo, "remote", "add", "origin", "https://github.com/Acme/App.git")

    env = {**os.environ, "HOME": str(fake_home)}
    ok = _run_cli("--json", cwd=repo, env=env)
    assert ok.returncode == 0, ok.stderr
    data = json.loads(ok.stdout)
    assert data["repo_key"] == "github.com/acme/app"
    assert Path(data["store_dir"]).is_relative_to(
        (fake_home / ".manifest-dev" / "projects").resolve()
    )

    _git(
        repo,
        "remote",
        "set-url",
        "origin",
        "https://user:ghp_LEAKCHECK@github.com/acme/../../etc?token=tok_LEAKCHECK",
    )
    bad = _run_cli(cwd=repo, env=env)
    assert bad.returncode == 2
    assert "ghp_LEAKCHECK" not in bad.stderr
    assert "tok_LEAKCHECK" not in bad.stderr
