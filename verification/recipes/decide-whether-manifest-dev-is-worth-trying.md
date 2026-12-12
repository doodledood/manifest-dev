---
kind: walk
covers: README.md, site/index.html, NORTH_STAR.md, docs/adr/20261212-judge-decisions-even-when-nothing-ships.md
ask-first: a fresh AI reader walks the documents, which uses model quota
dry-run: honored
---
# Decide whether manifest-dev is worth trying

A reader comes to these documents to decide whether manifest-dev is worth trying, and should end able to say what problem it solves and what it costs them to adopt.

## How a user reaches it

`README.md` → *A project that remembers* and *Choose an entry point* and *What it costs*; `site/index.html` → *Intro*

## Scenarios

### fresh-reader
Run: `scripts/walk.sh 'Decide whether manifest-dev is worth trying. End able to say what problem it solves and what it costs them to adopt. The sections to rely on: README.md → A project that remembers, Choose an entry point, and What it costs; site/index.html → Intro.' README.md site/index.html`
Proves: the reader ends able to say what problem it solves and what it costs them to adopt, and names nothing it had to guess that blocks the task.
Check: read

### decision-quality
Run: `scripts/walk.sh 'A receiver already prohibited an export format in its public contract when a team chose it. Another receiver changed the contract only after a sound choice. An investigation found a working built-in export and avoided a rewrite. Explain which decisions count against the measure, what remains unknown and what could disprove the bet.' NORTH_STAR.md docs/adr/20261212-judge-decisions-even-when-nothing-ships.md`
Proves: the reader identifies only the first as an avoidable miss, explains why the verified no-change decision earns credit, leaves unobserved results unknown and names the comparison with direct work including cost.
Check: read

## Gotchas

- The reader gets only the named documents, whole, and the sections to rely on; a reader that can browse the code proves nothing about the documents.
- When the document is at fault, not the recipe, report it and fix the document; never weaken the recipe to pass.
