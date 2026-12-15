"""Project opt-in and the plain trailer block shared by all record operations."""

from __future__ import annotations

import re
from collections.abc import Iterator
from pathlib import Path

ROOT = "<!-- manifest-dev-ranked-backlog -->"


def declarations(path: Path) -> Iterator[str]:
    """Read only bare settings outside Markdown examples and HTML comments."""
    fence = ""
    closing = ""
    quoted = False
    for raw in path.read_text(encoding="utf-8").split("\n"):
        if closing:
            if closing in raw.lower():
                closing = ""
            continue
        if fence:
            if re.fullmatch(
                r" {0,3}" + fence[0] + "{" + str(len(fence)) + r",}\s*", raw
            ):
                fence = ""
            continue
        if not raw.strip():
            quoted = False
            continue
        if re.match(r"\s*>", raw):
            quoted = True
        if quoted:
            continue
        if match := re.match(r" {0,3}(`{3,}|~{3,})", raw):
            fence = match[1]
            continue
        if re.match(r"^(?: {4}|\t)", raw):
            continue
        if re.match(r"\s*ranked\s+(?:backlog|trailers?)\s*:", raw, re.I):
            yield raw
            continue
        if raw.rfind("<!--") > raw.rfind("-->"):
            closing = "-->"
        elif tag := re.match(
            r"\s*<(pre|code|blockquote|script|style|textarea)\b", raw, re.I
        ):
            end = f"</{tag[1].lower()}>"
            if end not in raw.lower():
                closing = end


def settings(path: Path, scope: str) -> tuple[str, list[str]]:
    orders: dict[str, str] = {}
    names: list[str] = []
    for raw in declarations(path):
        if raw.startswith("Ranked backlog: "):
            match = re.fullmatch(
                r"Ranked backlog: (store|effort:[\w.-]+) (github:[1-9][0-9]*(?:/[1-9][0-9]*)?|files|tracker:\S+) *",
                raw,
            )
            if not match or match[1] in orders:
                raise ValueError("invalid or repeated ranked scope")
            orders[match[1]] = match[2]
        elif raw.startswith("Ranked trailer: "):
            name = raw.removeprefix("Ranked trailer: ")
            if not re.fullmatch(r"[A-Za-z][A-Za-z0-9]*(?:-[A-Za-z0-9]+)*", name) or any(
                n.lower() == name.lower() for n in names
            ):
                raise ValueError("invalid or repeated trailer name")
            names.append(name)
        else:
            raise ValueError("expected a standalone ranked setting")
    if scope not in orders or ("store" in orders and len(orders) != 1):
        raise ValueError("no unique Ranked backlog setting for this scope")
    targets = [v.split("/")[0] for v in orders.values() if v.startswith("github:")]
    if len(set(targets)) != len(targets) or (targets and len(targets) != len(orders)):
        raise ValueError("conflicting ranked destinations")
    return orders[scope], names


def trailers(data: dict[str, object], names: list[str]) -> str:
    supplied = data.get("trailers", {})
    if not isinstance(supplied, dict) or supplied.keys() != set(names):
        raise ValueError("trailers must match the declared names")
    lines = []
    for name in names:
        value = supplied[name]
        if (
            not isinstance(value, str)
            or value != value.strip()
            or not re.fullmatch(r"[^\W_](?:[^\W_]|[ .,'()+/:-])*", value)
            or re.search(r"(?i)\b(?:www\.|[a-z]+://)", value)
        ):
            raise ValueError("expected a plain trailer value without links or markup")
        lines.append(f"{name}: {value}\n")
    return "\n" + "".join(lines) if lines else ""


def separate(body: str, names: list[str]) -> tuple[str, str]:
    """Validate a stored trailer block without assuming the current writer's values."""
    if not names:
        return body, ""
    content, sep, tail = body.removesuffix("\n").rpartition("\n\n")
    values = {}
    for text in tail.split("\n"):
        name, _, value = text.partition(": ")
        values[name] = value
    suffix = trailers({"trailers": values}, names)
    if not sep or suffix != "\n" + tail + "\n":
        raise ValueError("missing or malformed stored trailers")
    return content + "\n", suffix
