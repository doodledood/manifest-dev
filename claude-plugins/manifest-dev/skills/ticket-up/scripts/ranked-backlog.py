"""Render or check JSON offline by default. Read or publish a configured GitHub order explicitly."""

from __future__ import annotations

import argparse
import json
import re
import sys
from datetime import date, datetime
from pathlib import Path

from policy import ROOT, settings, trailers


def unique(pairs: list[tuple[str, object]]) -> dict[str, object]:
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError("duplicate field or ID")
    return result


def item_id(value: object) -> str:
    if not isinstance(value, str) or not re.fullmatch(r"#?[\w.-]+(?:/[\w.-]+)*", value):
        raise ValueError("expected a single Ticket ID")
    return value


def line(value: object) -> str:
    if (
        not isinstance(value, str)
        or not value.strip()
        or not value.isprintable()
        or "<" in value
        or "@" in value
        or "](" in value
    ):
        raise ValueError("use one plain line without markup or mentions")
    return value


def pair(value: object) -> tuple[str, str]:
    if not isinstance(value, list) or len(value) != 2:
        raise ValueError("expected a pair")
    return line(value[0]), line(value[1])


def timestamp(value: object) -> str:
    text = line(value)
    fmt = "%Y-%m-%dT%H:%M:%SZ"
    try:
        valid = datetime.strptime(text, fmt).strftime(fmt) == text
    except ValueError:
        valid = False
    if not valid:
        raise ValueError("expected a UTC timestamp with seconds")
    return text


def render(data: dict[str, object]) -> str:
    live, rows, pending = data["open"], data["rows"], data["pending"]
    if (
        not isinstance(live, dict)
        or not isinstance(rows, list)
        or not isinstance(pending, dict)
    ):
        raise ValueError("expected open and pending maps and an ordered list of rows")
    observed = timestamp(data["as_of"])
    full = timestamp(data["last_full"])
    edited = timestamp(data["edited"])
    if not full <= observed <= edited:
        raise ValueError("inconsistent observation, comparison or edit time")
    seen: set[str] = set()
    ranking = []
    delta = []
    for pos, row in enumerate(rows, 1):
        key, reason = pair(row)
        item_id(key)
        if key in seen or key not in live:
            raise ValueError(f"duplicate or non-open ID {key}")
        title, _, why = reason.partition(": ")
        if (
            not title.strip()
            or not why.strip()
            or re.search(r"\[(provisional|blocked by\b)", reason, re.IGNORECASE)
        ):
            raise ValueError(f"{key} needs a title and reason without managed marks")
        if not isinstance(live[key], list):
            raise ValueError(f"{key} needs an array of open blockers")
        blockers = [item_id(b) for b in live[key]]
        if len(set(blockers)) != len(blockers):
            raise ValueError(f"duplicate blocker on {key}")
        for blocker in blockers:
            if blocker in live and blocker not in seen:
                raise ValueError(f"{key} needs {blocker} ahead of it")
        marks = "".join(f" [blocked by {b}]" for b in blockers)
        if key in pending:
            added, actor = pair(pending[key])
            try:
                valid_date = date.fromisoformat(added).isoformat() == added
            except ValueError:
                valid_date = False
            if not valid_date:
                raise ValueError("expected an intake date in YYYY-MM-DD form")
            if added > edited[:10]:
                raise ValueError(f"{key} added after edit")
            delta.append(
                f"- {key} (provisional #{pos}) — {reason} [added {added}, by {actor}]"
            )
            marks += " [provisional]"
        ranking.append(f"{pos}. {key} {reason}{marks}")
        seen.add(key)
    if seen != live.keys() or not seen.issuperset(pending):
        raise ValueError("open membership or pending IDs disagree")
    return "\n".join(
        [
            ROOT,
            f"As of: {observed}",
            f"Open issues ranked: {len(seen)}",
            f"Last full re-rank: {full}",
            f"Last edit: {edited}",
            "",
            "### New since last planning",
            *(delta or ["None."]),
            "",
            "### Full ranking",
            *ranking,
            "",
        ]
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    parser.add_argument(
        "action", nargs="?", choices=["render", "read", "publish"], default="render"
    )
    parser.add_argument(
        "--config",
        type=Path,
        help="trusted store config (required for trailers, defaults to tickets/store-config.md for GitHub)",
    )
    parser.add_argument("--scope", default="store", help="store or effort:<slug>")
    parser.add_argument("--repo", help="confirmed GitHub owner/repository")
    parser.add_argument(
        "--actor", help="expected automation login from the trusted project"
    )
    parser.add_argument(
        "--base",
        help="reviewed revision from read, or new for initial full publication",
    )
    args = parser.parse_args()
    try:
        github = args.action != "render"
        names: list[str] = []
        destination = ""
        if github or args.config:
            destination, names = settings(
                args.config or Path("tickets/store-config.md"), args.scope
            )
        if github:
            if not args.repo or not args.actor or not destination.startswith("github:"):
                raise ValueError(
                    "GitHub publication needs a configured GitHub scope, --repo and --actor"
                )
            from publication import Publisher

            publisher = Publisher(args.repo, args.actor, destination, args.scope, names)
            if args.action == "read":
                body, revision = publisher.read()
                sys.stdout.write(body)
                print(f"Base: {revision}", file=sys.stderr)
                return 0
        data = json.load(sys.stdin, object_pairs_hook=unique)
        if not isinstance(data, dict):
            raise ValueError("expected a JSON object")
        suffix = trailers(data, names)
        result = render(data) + suffix
        if "record" in data:
            record = data["record"]
            if not isinstance(record, str) or record.removesuffix("\n") != result[:-1]:
                raise ValueError(
                    "record differs from expected order, delta, header or trailers"
                )
        if github:
            print(publisher.publish(result, suffix, args.base, data))
        elif "record" not in data:
            sys.stdout.write(result)
    except (TypeError, AttributeError) as exc:
        print(
            f"Cannot verify ranked backlog: malformed input or GitHub response ({type(exc).__name__})",
            file=sys.stderr,
        )
        return 1
    except (KeyError, ValueError, OSError) as exc:
        print(f"Cannot verify ranked backlog: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
