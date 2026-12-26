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

## 2. Invariants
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
## 3. Deliverables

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

## 4. Assumptions & Notes
- [ASM-1] Singers practice alone with earphones | Default: yes | Impact if wrong: the mix is tuned for the wrong setting.
````
