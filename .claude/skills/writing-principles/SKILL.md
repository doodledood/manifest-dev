---
name: writing-principles
description: 'Writing principles for manifest-dev: how its maintainer wants the text people read — READMEs, guides, decision records, the site and pull request descriptions — written, and why. Use before deciding on, planning, writing or reviewing such text in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Keep living docs current and timeless.** Update documents, comments, and descriptions in the same change as what they describe, stating how the system works as it stands without change narration or relative time ("as of now", "currently", "newly added", "previously", "soon") and anchoring genuinely time- or version-bound facts to an explicit date or release — stale prose and unanchored timing rot silently and bury current behavior in past diffs. Yields for dated records (decision records, changelogs, release notes, migration notices, postmortems, and dated proposals) whose job is preserving change over time.
- **Lead with what the reader must decide or do.** Open documents with what the reader needs to decide or act on, putting background after — readers stop early and read endings least. Yields for searchable reference material and sequential tutorials or narratives that build step by step.
- **Reports end at the destination.** A report or document presents the verified result, with what was worked around and what is still blocked or left undone, and folds corrections in rather than retelling the false starts behind it — readers act on the conclusion, not a transcript of the search. Yields for append-only logs or postmortems where chronology is the deliverable.
- **Use one term per concept.** One thing goes by one term throughout the text the project shows and writes — a second word for the same thing reads as a second thing. Yields when quoting another source's term, marked as theirs, or when two audiences know the thing by different words; then map both to one defined term.
- **Match the reader's vocabulary and detail level.** Text uses words its intended reader already knows, at the detail they need, and keeps internal plumbing (commit hashes, internal IDs, file paths) out of text for readers who are not technical — a word the reader must look up, or plumbing they cannot use, stops them there. Yields for a term the project coins, which is defined once where a reader first meets it, or when the reader asks for internal detail.
- **Cut filler for concrete facts.** Cut throat-clearing, empty intensifiers, and unbacked superlatives in favor of concrete facts, actions, or reasons — filler delays the point and makes real claims read like marketing. Yields for social greetings or creative writing where warmth or cadence is the point.
- **Prove how-tos from a clean start.** A how-to lets a reader new to the task complete it from the page alone, shown by such a reader or a clean-environment solo walkthrough having done so — the writer cannot see the step they kept in their head. Yields where the page links to the single home of a fact rather than copying it, or for small factual corrections where the procedure itself did not change.
- **Explain systems as a problem-driven progression.** When readers need to see how parts connect, an architecture doc, guide or explanatory narrative opens with a diagram or spatial map, then explains the system from its simple baseline through the real problem left over that earns each next stage, rather than listing its parts — readers can place each part and see why machinery exists when they see the failure that earned it. Yields for short reference lookups.
- **Fit voice to the moment.** Voice stays human and consistent across touchpoints — naming what it stays short of when a distinct tone is chosen — while tapering to the person's moment: plain, swift facts, accountability, and next steps first when something breaks or stakes are high, quieter inside repeated daily work, and absent from outputs the person presents as their own — jokes or corporate deflection during failure spend trust, and marketing voice inside daily tools or a person's own work gets in the way. Yields for creative or editorial writing whose reader chose that voice.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling writing work done — check it against these principles
from a fresh start (a new session, or a reviewer who did not do the work; skip small, local or
reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check, and
if structural departures remain afterward — or two principles genuinely collide — stop and surface
the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the
principle and why. Whenever you cite a principle from this skill, name the specific choice it
changed, and cite only skills you read in this session.
