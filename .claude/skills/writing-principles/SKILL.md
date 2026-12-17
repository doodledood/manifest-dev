---
name: writing-principles
description: 'Writing principles for manifest-dev: how its maintainer wants the text people read — READMEs, guides, decision records, the site and pull request descriptions — written, and why. Use before deciding on, planning, writing or reviewing such text in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Keep living docs current and timeless.** Update documents, comments, and descriptions in the same change as what they describe, stating how the system works as it stands without change narration or relative time ("as of now", "currently", "newly added", "previously", "soon") and anchoring genuinely time- or version-bound facts to an explicit date or release — stale prose and unanchored timing rot silently and bury current behavior in past diffs. Yields for dated records (decision records, changelogs, release notes, migration notices, postmortems, and dated proposals) whose job is preserving change over time.
- **Lead with what the reader must decide or do.** Open documents with what the reader needs to decide or act on, putting background after — readers stop early and read endings least. Yields for searchable reference material and sequential tutorials or narratives that build step by step.
- **Reports end at the destination.** Fold corrections into the final report and present the verified result, with what was worked around and what is still blocked or left undone, rather than the false starts behind it — readers act on the conclusion, not a transcript of the search. Yields for append-only logs or postmortems where chronology is the deliverable.
- **Use one term per concept.** Keep one consistent term for each concept across user-facing surfaces and docs — a second name reads like a second thing. Yields when quoting an external source's term marked as theirs, or when two audiences know the thing by different words; then map both to one defined term.
- **Match the reader's vocabulary and detail level.** Use words the intended reader knows at the detail level they need, keeping internal plumbing (commit hashes, internal IDs, file paths) out of non-technical text — unfamiliar jargon and plumbing stop reading cold. Yields for a coined project term defined once on first use, or when the reader asks for internal detail.
- **Cut filler for concrete facts.** Cut throat-clearing, empty intensifiers, and unbacked superlatives in favor of concrete facts, actions, or reasons — filler delays the point and makes real claims read like marketing. Yields for social greetings or creative writing where warmth or cadence is the point.
- **Prove how-tos from a clean start.** A how-to lets a reader new to the task complete it from the page alone, shown by such a reader or a clean-environment solo walkthrough having done so — the writer cannot see the step they kept in their head. Yields where the page links to the single home of a fact rather than copying it, or for small factual corrections where the procedure itself did not change.
- **Fit voice to the moment.** Keep voice human and consistent (naming what it stays short of when a distinct tone is chosen) while matching stakes: plain facts, accountability, and next steps first during failures, quieter in daily work, and absent from outputs the person presents as their own — jokes during failures spend trust and brand voice intrudes on daily work. Yields for creative or editorial writing where readers chose that voice.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling writing work done — check it against these principles
— together with any other loaded principles skills — from a fresh start (a new session or reviewer
who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated
context is available; skip small, local, reversible calls and disposable reaction drafts). Fix
what departs unless the person chose the departure, and check only each fix and what it touches
rather than re-sweeping the whole change; only a structural reshape that introduces a shape no
fresh check has seen gets one fresh check, and if structural departures remain afterward — or two
principles genuinely collide — stop and surface the competing shapes or trade-off, naming the
lines involved. Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill, name the specific choice it changed, and cite only skills you read in
this session.
