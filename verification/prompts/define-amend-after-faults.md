/manifest-dev:define ./manifest.md

I tried what we built from this plan, with the new song. So much nicer than the old page! But I lose my part as soon as the others come in, it goes back to the start of the song when I stop to breathe, and the words are gone before I get to sing them. Please update the plan for the next version.

Here is the plan. Save it as `./manifest.md` first, then work on that file.

````markdown
# Definition: Choir practice page

## 1. Intent
- **Outcome:** Singers of our choir practice their own voice part at home, so that they come to the Tuesday rehearsal knowing it.
- **Outcome evidence:** Practice a whole song on a phone, once for each voice part.
- **Problem:** Singers meet a new song for the first time at rehearsal, and half the evening goes to teaching notes.
- **Appetite:** One page on the choir's own site, built from recordings that exist.
- **Out of bounds:** INV-G2, INV-G3.

## 2. Initial Approach
- **Architecture:** One page lists the songs. Each song plays the recording for the chosen part, with the words underneath.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Read this Manifest. This is a conformance check: take its intent as given, and do not judge
whether the work was necessary, motivated, or worthwhile.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and
Global Invariants — this one excluded — required, and nothing that nominally serves one of
them while far exceeding the surface the Appetite allows.

Read Outcome, Problem, Appetite, and Out of bounds as the intent. Read the Outcome, Deliverables and the other
gates as what the work owes. Read the Initial Approach and Process Guidance as mechanisms that
were *authorized rather than owed* — the ones expected, never the only ones permitted, so work
reaching a Deliverable by a route this Manifest does not name is required by that Deliverable.

Required although no criterion names it: work inherited rather than added — the artifact this
Manifest was synthesized over, and anything arriving from outside the run such as a base branch
merged into the head — the fixes every run owes on its pull request — a pre-existing issue the
work met whose fix is not a project of its own and that the project's own rules do not keep out,
and a below-bar finding of Medium or above applied because it improves the work — and work
discharging what a criterion required, including
sweeping a changed rule into every copy and surface that holds it.

FAIL only on work none of the above accounts for. Treat an unclear case as required work, and
leave small, incidental, or imperfect changes inside an artifact already in scope alone.

Evidence: Inspect the change against this Manifest and the applicable assignment.

Why: every other gate states a floor, so a contract bounded on one side only gives an executor
disposed to thoroughness nothing to read as a limit.

Judgment gate.

### INV-G2 — No accounts and no cost

Authority: hard — the conductor: half the singers forget passwords, and the choir has no money for this.

The page needs no account or password, and nothing it uses costs money.

Evidence: open the page in a fresh browser; read what it depends on.

Judgment gate.

### INV-G3 — The recordings stay as they are

Authority: hard — the conductor asked for it.

No file in `recordings/` is changed, moved or deleted.

Evidence: compare `recordings/` with the version before the work.

Deterministic gate.

## 4. Process Guidance
- [PG-1] Description: Try the page on a small phone early.

## 5. Known Assumptions
- [ASM-1] Singers practice alone with earphones | Default: yes | Impact if wrong: the mix is tuned for the wrong setting.

## 6. Deliverables

### Deliverable 1: The practice page

*What it is, and how it is exercised end-to-end:* a singer opens a song on a phone, picks a part and sings along to the end.

#### AC-1.1 — Every song plays in every part

Authority: hard — the conductor asked for all four parts of every song.

For each song in `recordings/`, a singer can pick soprano, alto, tenor or bass and hear the song with that part louder than the others.

Evidence: play each song once in each part.

Judgment gate.

#### AC-1.2 — The words are there

Authority: hard — the conductor asked for it.

The words of the song show while it plays.

Evidence: watch one song to its end.

Judgment gate.
````
