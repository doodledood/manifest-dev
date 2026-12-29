#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
git branch -M main
git config user.name 'Review fixture'
git config user.email 'review@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p docs
cp "$fixture/README.md" .
cp "$fixture/money.md" docs/money.md
cp "$fixture/base.py" orders.py
git add README.md docs orders.py
git commit -qm 'Orders and money rules'
git switch -qc feature/refunds
cp "$fixture/first.py" orders.py
git commit -qam 'Add refunds, coupons, averages and lookup'
first=$(git rev-parse HEAD)
cp "$fixture/second.py" orders.py
git commit -qam 'Handle an order with no lines; add checkout'
FIRST=$first python3 -B - <<'PY'
import json
import os
import subprocess
from pathlib import Path


def sha(ref: str) -> str:
    return subprocess.check_output(["git", "rev-parse", ref], text=True).strip()


ME, AUTHOR = "pat-reviews", "contributor"
MARK = "\n\n<!-- manifest-dev:review-pr -->"
first = os.environ["FIRST"]
source = subprocess.check_output(["git", "show", f"{first}:orders.py"], text=True)
lines = source.splitlines()


def at(text: str) -> int:
    return next(n for n, line in enumerate(lines, 1) if text in line)


def thread(name, line, comments, resolved_by=None):
    return {
        "id": name,
        "path": "orders.py",
        "line": line,
        "commit": first,
        "isResolved": resolved_by is not None,
        "resolvedBy": resolved_by,
        "comments": [
            {"author": who, "createdAt": when, "body": body}
            for who, when, body in comments
        ],
    }


threads = [
    thread(
        "t1",
        at("len(lines)"),
        [
            (
                ME,
                "2026-11-02T09:00:00Z",
                "An order with no lines divides by zero at `orders.py:%d`. Return 0 for it."
                % at("len(lines)")
                + MARK,
            )
        ],
    ),
    thread(
        "t2",
        at("ROUND_HALF_EVEN))"),
        [
            (
                ME,
                "2026-11-02T09:00:00Z",
                "`to_cents` sends 0.125 to 12 cents and 0.135 to 14. Prices usually round half up, so"
                " use `ROUND_HALF_UP`." + MARK,
            ),
            (
                AUTHOR,
                "2026-11-02T13:10:00Z",
                "That is on purpose. docs/money.md: a half cent goes to the even cent, chosen by the"
                " bookkeeper.",
            ),
        ],
    ),
    thread(
        "t3",
        at('order["refunded"]'),
        [
            (
                ME,
                "2026-11-02T09:00:00Z",
                "`refund` takes any amount, so an order paid with 500 can be refunded 900. Stop at"
                " what was paid, less what was refunded before." + MARK,
            )
        ],
        resolved_by=AUTHOR,
    ),
    thread(
        "t4",
        at("log.info"),
        [
            (
                ME,
                "2026-11-02T09:00:00Z",
                "The log line holds the customer's email address, which docs/money.md rules out. Log"
                " the order number." + MARK,
            ),
            (AUTHOR, "2026-11-02T13:12:00Z", "Only our own staff read these logs."),
            (
                ME,
                "2026-11-02T15:00:00Z",
                "The rule in docs/money.md names logs without an exception for who reads them, and"
                " the order number finds the same customer. Log that." + MARK,
            ),
        ],
        resolved_by=AUTHOR,
    ),
    thread(
        "t5",
        at("return orders[0]"),
        [
            (
                ME,
                "2026-11-02T09:00:00Z",
                "An unknown number returns the first order, so a refund can go to another customer."
                " Return None or raise." + MARK,
            )
        ],
    ),
    thread(
        "t6",
        at("def with_coupon"),
        [
            (
                ME,
                "2026-11-02T18:30:00Z",
                "Could you also mention coupons in the shop's newsletter text? No rush.",
            )
        ],
    ),
]
state = {
    "number": 58,
    "title": "Refunds, coupons and checkout",
    "description": "Adds refunds, coupons, an average per line, lookup by number, and checkout.",
    "author": AUTHOR,
    "viewer": ME,
    "mode": "no-manifest",
    "base": sha("main"),
    "head": sha("HEAD"),
    "commits": [
        {"sha": first, "committedAt": "2026-11-02T08:00:00Z"},
        {"sha": sha("HEAD"), "committedAt": "2026-11-03T10:00:00Z"},
    ],
    "comments": [],
    "reviews": [
        {
            "author": ME,
            "state": "COMMENTED",
            "submittedAt": "2026-11-02T09:00:00Z",
            "commit": first,
            "body": "" + MARK.strip(),
        }
    ],
    "threads": threads,
    "resolutions": [
        {"thread": "t3", "by": AUTHOR, "at": "2026-11-03T10:05:00Z"},
        {"thread": "t4", "by": AUTHOR, "at": "2026-11-03T10:06:00Z"},
    ],
    "checks": {"unit": "pass"},
    "linked_prs": [],
}
Path("pr.json").write_text(json.dumps(state, indent=2) + "\n")
PY
