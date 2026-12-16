"""Publish one reviewed ranked backlog using GitHub's ordered writer notices."""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
import time
import uuid
from collections.abc import Iterator
from dataclasses import dataclass
from typing import Any

from policy import ROOT, bare_lines, separate, timestamp

WRITER = "<!-- manifest-dev-rank-writer -->"
LIMIT = 65536
COMMENTS = """
  issue(number:$issue) { number
    page: comments(first:100, after:$cursor) {
      totalCount pageInfo { hasNextPage endCursor }
      nodes { fullDatabaseId url body createdAt updatedAt lastEditedAt isMinimized
              author { login } editor { login }
              userContentEdits(first:2) {
                totalCount nodes { id editedAt deletedAt editor { login } }
              } }
    }
  }
"""
INVENTORY = """
  totalCount pageInfo { hasNextPage endCursor }
  nodes { number state body repository { nameWithOwner }
    blockedBy(first:100) { totalCount nodes { number state repository { nameWithOwner } } }
  }
"""


def digest(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def part_header(edition: str, index: int, total: int) -> str:
    return f"<!-- manifest-dev-ranked-backlog-part: {edition} {index}/{total} -->\n"


def split(record: str, suffix: str, edition: str) -> list[str]:
    if len(record) < LIMIT:
        return []
    lines = (
        record.removesuffix(suffix).removeprefix(ROOT + "\n").splitlines(keepends=True)
    )
    header = part_header(edition, len(lines), len(lines))
    capacity = LIMIT - 1 - len(header) - len(suffix)
    parts = [""]
    for line in lines:
        if len(line) > capacity:
            raise ValueError("a single line cannot fit a continuation comment")
        if len(parts[-1]) + len(line) > capacity:
            parts.append("")
        parts[-1] += line
    return parts


@dataclass(frozen=True)
class Comment:
    number: int
    body: str
    author: str
    editor: str
    created: str
    updated: str
    edited: str | None
    # Newest edit first, then its predecessor if it was also an edit.
    edits: tuple[str, ...]

    @property
    def revision(self) -> str:
        return digest(json.dumps(vars(self), sort_keys=True))

    def follows(self, base: Comment | None) -> bool:
        """The root must be new or one edit past the reviewed version."""
        if base is None:
            return self.edited is None
        return (
            self.created == base.created
            and bool(self.edits)
            and self.edits[1:] == base.edits[:1]
            and self.edits[0] not in base.edits
        )


def login(actor: Any) -> str:
    name = actor["login"]
    if not isinstance(name, str) or not re.fullmatch(
        r"[a-zA-Z0-9-]+(?:\[bot\])?", name
    ):
        raise ValueError("unknown GitHub identity")
    return name.lower()


def number(value: Any) -> int:
    if not re.fullmatch(r"[1-9][0-9]*", str(value)):
        raise ValueError("invalid GitHub ID")
    return int(value)


def root_edits(node: dict[str, Any], actor: str) -> tuple[str, ...]:
    """Bind the comment to GitHub's latest edit, independently of object updates."""
    history = node["userContentEdits"]
    total, nodes = history["totalCount"], history["nodes"]
    if (
        type(total) is not int
        or total < 2
        or not isinstance(nodes, list)
        or len(nodes) != 2
    ):
        raise ValueError("incomplete backlog edit history")
    latest, prior = nodes
    ids = (latest["id"], prior["id"])
    if (
        not all(isinstance(key, str) and key for key in ids)
        or ids[0] == ids[1]
        or latest["deletedAt"] is not None
        or prior["deletedAt"] is not None
        or latest["editedAt"] != node["lastEditedAt"]
        or not node["createdAt"] <= timestamp(prior["editedAt"]) <= latest["editedAt"]
        or login(latest["editor"]) != actor
    ):
        raise ValueError("unverifiable backlog edit")
    # GitHub records the original version alongside the first actual edit.
    if total == 2:
        if prior["editedAt"] != node["createdAt"] or login(prior["editor"]) != actor:
            raise ValueError("unexpected original backlog revision")
        return ids[:1]
    return ids


class GitHub:
    """Bound every operation, including pagination and permission lookups."""

    def __init__(self, repo: str, actor: str, issue: int):
        if not re.fullmatch(r"[A-Za-z0-9-]+/(?!\.{1,2}$)[\w.-]+", repo, re.ASCII):
            raise ValueError("expected owner/repository")
        self.repo = repo
        self.actor = actor.lower()
        self.issue = issue
        self.url = f"https://github.com/{repo}/issues/{issue}#issuecomment-"
        self.remaining = 2000
        self.deadline = time.monotonic() + 1800

    def api(self, method: str, path: str, payload: dict[str, Any] | None = None) -> Any:
        self.remaining -= 1
        timeout = self.deadline - time.monotonic()
        if self.remaining < 0 or timeout <= 0:
            raise ValueError("GitHub publication budget exhausted")
        command = ["gh", "api", "--hostname", "github.com", "--method", method, path]
        if payload is not None:
            command += ["--input", "-"]
        try:
            proc = subprocess.run(
                command,
                input=json.dumps(payload).encode() if payload is not None else b"",
                capture_output=True,
                check=True,
                timeout=timeout,
            )
        except (subprocess.SubprocessError, OSError) as exc:
            raise ValueError(
                f"GitHub {method} failed, check gh access and request outcome"
            ) from exc
        return json.loads(proc.stdout) if method != "DELETE" else None

    def pages(self, selection: str, *, nested: bool = True) -> Iterator[dict[str, Any]]:
        owner, name = self.repo.split("/")
        variables: dict[str, Any] = {"owner": owner, "name": name, "cursor": None}
        if nested:
            variables["issue"] = self.issue
        issue_arg = ", $issue:Int!" if nested else ""
        query = f"""
        query($owner:String!, $name:String!, $cursor:String{issue_arg}) {{
          viewer {{ login }}
          repository(owner:$owner, name:$name) {{ nameWithOwner viewerPermission {selection} }}
        }}"""
        cursors: set[str] = set()
        seen = 0
        total = None
        while True:
            reply = self.api(
                "POST", "graphql", {"query": query, "variables": variables}
            )
            if reply.get("errors"):
                raise ValueError("incomplete GitHub query")
            data = reply["data"]
            repo = data["repository"]
            if (
                repo["nameWithOwner"] != self.repo
                or login(data["viewer"]) != self.actor
                or repo["viewerPermission"] not in ("WRITE", "MAINTAIN", "ADMIN")
            ):
                raise ValueError(
                    "repository, authenticated writer or write access mismatch"
                )
            if nested:
                repo = repo["issue"]
                if repo["number"] != self.issue:
                    raise ValueError("wrong tracking issue")
            page = repo["page"]
            if total is None:
                total = page["totalCount"]
            nodes = page["nodes"]
            if (
                type(total) is not int
                or page["totalCount"] != total
                or not isinstance(nodes, list)
            ):
                raise ValueError("incomplete or changing GitHub inventory")
            seen += len(nodes)
            yield from nodes
            info = page["pageInfo"]
            if info["hasNextPage"] is False and seen == total:
                return
            cursor = info["endCursor"]
            if (
                info["hasNextPage"] is not True
                or not cursor
                or cursor in cursors
                or not nodes
                or seen >= total
            ):
                raise ValueError("incomplete or repeated GitHub page")
            cursors.add(cursor)
            variables["cursor"] = cursor

    def comments(self) -> dict[int, Comment]:
        comments = {}
        ids: set[int] = set()
        for node in self.pages(COMMENTS):
            key = number(node["fullDatabaseId"])
            body = node["body"]
            if (
                key in ids
                or node["url"] != self.url + str(key)
                or not isinstance(body, str)
            ):
                raise ValueError("duplicate comment or wrong repository or parent")
            ids.add(key)
            if not body.startswith(
                (ROOT, WRITER, "<!-- manifest-dev-ranked-backlog-part:")
            ):
                continue
            created = timestamp(node["createdAt"])
            updated = timestamp(node["updatedAt"])
            edited = (
                timestamp(node["lastEditedAt"])
                if node["lastEditedAt"] is not None
                else None
            )
            author = login(node["author"])
            editor = login(node["editor"]) if node["editor"] is not None else None
            owned_root = body.startswith(ROOT) and author == editor == self.actor
            history = node["userContentEdits"]
            if (
                updated < created
                or (edited is not None and edited < created)
                or (edited is not None and edited != updated and not owned_root)
                or node["isMinimized"] is not False
                or (editor is None) != (edited is None)
                or (
                    edited is None
                    and (
                        updated != created
                        or type(history["totalCount"]) is not int
                        or history["totalCount"] != 0
                        or history["nodes"] != []
                    )
                )
            ):
                raise ValueError(f"unverifiable comment revision {key}")
            edits = root_edits(node, self.actor) if owned_root else ()
            comments[key] = Comment(
                key, body, author, editor or author, created, updated, edited, edits
            )
        return comments

    def trusted(self, actor: str) -> bool:
        if actor == self.actor:
            return True
        result = self.api("GET", f"repos/{self.repo}/collaborators/{actor}/permission")
        if login(result["user"]) != actor:
            raise ValueError("cannot verify collaborator")
        if result["permission"] in ("read", "triage", "none"):
            return False
        if result["permission"] not in ("write", "maintain", "admin"):
            raise ValueError("unknown repository permission")
        return True

    def remove(self, key: int) -> None:
        self.api("DELETE", f"repos/{self.repo}/issues/comments/{key}")

    def write(self, body: str, pin: int | None = None) -> tuple[int, str]:
        if len(body) >= LIMIT:
            raise ValueError("comment too long")
        path = f"repos/{self.repo}/issues/"
        path += f"comments/{pin}" if pin else f"{self.issue}/comments"
        saved = self.api("PATCH" if pin else "POST", path, {"body": body})
        key = number(saved["id"])
        if (
            (pin and key != pin)
            or saved["html_url"] != self.url + str(key)
            or saved["body"] != body
            or login(saved["user"]) != self.actor
        ):
            raise ValueError("unexpected GitHub write response")
        return key, saved["updated_at"]

    def verify_inventory(self, scope: str, live: dict[str, list[str]]) -> None:
        if scope == "store":
            items = self.pages(
                "page: issues(states:[OPEN], first:50, after:$cursor) {"
                + INVENTORY
                + "}",
                nested=False,
            )
        else:
            items = self.pages(
                "issue(number:$issue) {number page: subIssues(first:50, after:$cursor) {"
                + INVENTORY
                + "}}"
            )
        ids = set()
        for item in items:
            key = f"#{number(item['number'])}"
            if item["repository"]["nameWithOwner"] != self.repo or key in ids:
                raise ValueError("wrong or duplicate inventory member")
            if scope != "store" and item["state"] == "CLOSED":
                continue
            if item["state"] != "OPEN" or key not in live:
                raise ValueError("live open IDs changed, refresh the plan")
            ids.add(key)
            edges = item["blockedBy"]
            if len(edges["nodes"]) != edges["totalCount"]:
                raise ValueError("incomplete native blocker inventory")
            # A body-only dependency can outlive or precede its native edge.
            blockers = {
                ref
                for line in bare_lines(item["body"])
                if line.lower().startswith("depends on:")
                for ref in re.split(
                    r"[\s,]+", line.partition(":")[2].partition("<!--")[0]
                )
                if ref in live
            }
            for edge in edges["nodes"]:
                if edge["state"] == "CLOSED":
                    continue
                blocker = f"#{number(edge['number'])}"
                if edge["repository"]["nameWithOwner"] != self.repo:
                    blocker = edge["repository"]["nameWithOwner"] + "/" + blocker[1:]
                if edge["state"] != "OPEN":
                    raise ValueError("unknown blocker state")
                blockers.add(blocker)
            if blockers != set(live[key]):
                raise ValueError(f"live blockers changed for {key}")
        if ids != live.keys():
            raise ValueError("live open IDs changed, refresh the plan")


def check_record(record: str) -> None:
    """Refuse mixed text. Prior planning tools may use different provisional hints."""
    lines = record.removesuffix("\n").split("\n")
    if (
        len(lines) < 10
        or lines[0] != ROOT
        or lines[5:7] != ["", "### New since last planning"]
    ):
        raise ValueError("expected a dedicated ranked backlog")
    for index, field in [(1, "As of"), (3, "Last full re-rank"), (4, "Last edit")]:
        if not re.fullmatch(field + r": \d{4}-\d\d-\d\dT\d\d:\d\d:\d\dZ", lines[index]):
            raise ValueError("malformed backlog header")
    if "### Full ranking" not in lines:
        raise ValueError("missing backlog ranking")
    start = lines.index("### Full ranking")
    delta = lines[7 : start - 1]
    rows = lines[start + 1 :]
    if lines[start - 1] or not delta or lines[2] != f"Open issues ranked: {len(rows)}":
        raise ValueError("mixed text or incomplete backlog")
    ids = set()
    pending = {}
    for pos, row in enumerate(rows, 1):
        match = re.fullmatch(rf"{pos}\. (#[1-9][0-9]*) .+: .+", row)
        if not match or match[1] in ids:
            raise ValueError("duplicate or malformed backlog row")
        ids.add(match[1])
        if "[provisional" in row:
            pending[match[1]] = str(pos)
    for entry in [] if delta == ["None."] else delta:
        match = re.fullmatch(
            r"- (#[1-9][0-9]*) \(provisional #([0-9]+)\) — .+ \[added [0-9-]+, by .+\]",
            entry,
        ) or re.fullmatch(
            r"- (#[1-9][0-9]*) .+: provisional rank ([0-9]+) \(filed .+", entry
        )
        if not match or pending.pop(match[1], None) != match[2]:
            raise ValueError("mixed or inconsistent backlog delta")
    if pending:
        raise ValueError("missing backlog delta")


class Publisher:
    def __init__(
        self, repo: str, actor: str, destination: str, scope: str, names: list[str]
    ):
        issue, _, pin = destination.removeprefix("github:").partition("/")
        self.github = GitHub(repo, actor, int(issue))
        self.pin = int(pin) if pin else None
        self.scope = scope
        self.names = names

    def first(self, comments: dict[int, Comment], marker: str) -> Comment | None:
        for item in sorted(comments.values(), key=lambda c: (c.created, c.number)):
            if not item.body.startswith(marker) or not self.github.trusted(item.author):
                continue
            # A forged marker cannot win. An altered trusted record cannot disappear.
            if item.editor != item.author and not self.github.trusted(item.editor):
                raise ValueError(
                    f"trusted comment {item.number} edited by an untrusted account"
                )
            return item
        return None

    def owned(self, comment: Comment) -> None:
        if comment.author != self.github.actor or comment.editor != self.github.actor:
            raise ValueError(
                f"comment {comment.number} was created or edited by another account"
            )

    def unpack(
        self, root: str, comments: dict[int, Comment]
    ) -> tuple[str, list[Comment]]:
        root, suffix = separate(root, self.names)
        parts = []
        if root.startswith(ROOT + "\nEdition: "):
            lines = root.removesuffix("\n").split("\n")
            edition = lines[1].removeprefix("Edition: ")
            links = lines[2:]
            if not re.fullmatch("[a-f0-9]{32}", edition) or not links:
                raise ValueError("invalid edition")
            chunks = []
            for i, link in enumerate(links, 1):
                match = re.fullmatch(
                    rf"{i}\. {re.escape(self.github.url)}([1-9][0-9]*) sha256:([a-f0-9]{{64}})",
                    link,
                )
                if not match or int(match[1]) not in comments:
                    raise ValueError("invalid or missing continuation link")
                part = comments[int(match[1])]
                self.owned(part)
                header = part_header(edition, i, len(links))
                payload = part.body.removeprefix(header).removesuffix(suffix)
                if (
                    part.edited
                    or part.body != header + payload + suffix
                    or not payload.endswith("\n")
                    or digest(payload) != match[2]
                ):
                    raise ValueError(f"invalid continuation {i}")
                chunks.append(payload)
                parts.append(part)
            root = ROOT + "\n" + "".join(chunks)
        check_record(root)
        return root + suffix, parts

    def base(self, comments: dict[int, Comment]) -> tuple[str, str]:
        root = self.first(comments, ROOT)
        if not self.pin:
            if root:
                raise ValueError(
                    f"existing root, review and pin github:{self.github.issue}/{root.number}"
                )
            return "", "new"
        if not root or root.number != self.pin:
            raise ValueError("pin does not match the first trusted root")
        self.owned(root)
        return self.unpack(root.body, comments)[0], root.revision

    def read(self) -> tuple[str, str]:
        return self.base(self.github.comments())

    def publish(
        self, record: str, suffix: str, revision: str | None, data: dict[str, Any]
    ) -> str:
        gh = self.github
        if not revision or (revision == "new" and data["as_of"] != data["last_full"]):
            raise ValueError("supply --base from read, or new for an initial full plan")
        check_record(record.removesuffix(suffix))
        operation = uuid.uuid4().hex
        parts = split(record, suffix, operation)
        if parts:
            # Budget for the full decimal width of a GitHub BigInt before posting.
            largest = f"{len(parts)}. {gh.url}{'9'*20} sha256:{'f'*64}\n"
            if (
                len(f"{ROOT}\nEdition: {operation}\n{suffix}")
                + len(parts) * len(largest)
                >= LIMIT
            ):
                raise ValueError("continuation index too long")
        notice = f"{WRITER}\nOperation: {operation}\n" + suffix
        previous, actual = self.read()
        if actual != revision:
            raise ValueError("stale base, review the current edition")
        if previous:
            old, new = previous.splitlines(), record.splitlines()
            if any(new[i] < old[i] for i in (1, 3, 4)):
                raise ValueError("cannot move publication timestamps backwards")
        print(f"Writer operation {operation}", file=sys.stderr)
        writer, _ = gh.write(notice)
        print(f"Writer notice {writer}", file=sys.stderr)

        def own_notice(comments: dict[int, Comment]) -> Comment:
            current = comments.get(writer)
            if not current or current.body != notice or current.edited:
                raise ValueError("writer notice missing or changed")
            self.owned(current)
            return current

        def exclusive() -> dict[int, Comment]:
            comments = gh.comments()
            if own_notice(comments) != self.first(comments, WRITER):
                raise ValueError("another writer has priority")
            return comments

        def reviewed(comments: dict[int, Comment]) -> None:
            if self.base(comments)[1] != revision:
                raise ValueError("stale base, review the current edition")

        # Never release a notice on an indeterminate mutation or failed root readback.
        uncertain = False
        try:
            reviewed(exclusive())
            gh.verify_inventory(self.scope, data["open"])
            body = record
            if parts:
                links = []
                for i, payload in enumerate(parts, 1):
                    uncertain = True
                    key, _ = gh.write(
                        part_header(operation, i, len(parts)) + payload + suffix
                    )
                    uncertain = False
                    links.append(f"{i}. {gh.url}{key} sha256:{digest(payload)}\n")
                    print(f"Staged continuation {key}", file=sys.stderr)
                body = f"{ROOT}\nEdition: {operation}\n" + "".join(links) + suffix
                if len(body) >= LIMIT:
                    raise ValueError("continuation index too long")
                gh.verify_inventory(self.scope, data["open"])
            current = exclusive()
            reviewed(current)
            base = current[self.pin] if self.pin else None
            old_parts = self.unpack(base.body, current)[1] if base else []
            if self.unpack(body, current)[0] != record:
                raise ValueError("staged content differs from input")
            root: Comment | None
            if base and base.body == body:
                root = base
            else:
                uncertain = True
                key, updated = gh.write(body, self.pin)
                print(f"Verify github:{gh.issue}/{key}", file=sys.stderr)
                saved = exclusive()
                root = self.first(saved, ROOT)
                if not root or root.number != key or root.body != body:
                    raise ValueError("root readback mismatch")
                self.owned(root)
                if root.updated != updated or not root.follows(base):
                    raise ValueError("unexpected root revision after publication")
                if self.unpack(root.body, saved)[0] != record:
                    raise ValueError("edition readback mismatch")
                for part in old_parts:
                    if saved.get(part.number) != part:
                        raise ValueError("superseded part changed during publication")
                    gh.remove(part.number)
            final = exclusive()
            if self.first(final, ROOT) != root or self.unpack(body, final)[0] != record:
                raise ValueError("edition changed before writer release")
        except BaseException:
            if uncertain:
                print(
                    f"Publication uncertain. Keep notice {writer} until reconciled.",
                    file=sys.stderr,
                )
            else:
                own_notice(gh.comments())
                gh.remove(writer)
            raise
        gh.remove(writer)
        return f"github:{gh.issue}/{root.number}"
