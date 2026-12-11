# Starter principles: Writing

- Skill: `writing-principles`
- Offered when: the project writes text other people read — documents, or the words on its screens and in its messages.

## Lines

- **Update docs in the same change.** Update documents, comments, and descriptions in the same change as what they describe — stale prose is trusted and misleads readers. Yields for decision records, which preserve what was decided and get superseded rather than edited.
- **Lead with what the reader must decide or do.** Open documents with what the reader needs to decide or act on, putting background after — readers stop early and read endings least. Yields for searchable reference material and sequential tutorials or narratives that build step by step.
- **Reports end at the destination.** Fold corrections into the final report and present the verified result, with what was worked around and what is still blocked or left undone, rather than the false starts behind it — readers act on the conclusion, not a transcript of the search. Yields for append-only logs or postmortems where chronology is the deliverable.
- **Use one term per concept.** Keep one consistent term for each concept across code, UI, and docs — a second name reads like a second thing. Yields when quoting an external source's term marked as theirs.
- **Write in the reader's vocabulary.** Use words the intended reader already knows — unfamiliar jargon stops reading cold. Yields for a coined project term defined once on first use.
- **Cut filler for concrete facts.** Replace throat-clearing, empty intensifiers, and unbacked superlatives with concrete facts, actions, or reasons — filler delays the point and sounds like hype. Yields for social greetings or creative writing where warmth or cadence is the point.
- Only where the project keeps how-to documents: **Prove how-tos from a clean start.** Verify every how-to works from the page alone, shown by a new reader or a clean-environment solo walkthrough completing it — writers miss steps kept in their head. Yields where the page links to a single home rather than copying it, or for small factual fixes leaving steps intact.
- Only where the project documents tools, APIs, or external interfaces: **Verify external schemas before documenting them.** Read exact tool, API, and parameter names from the live schema rather than internal code names — undocumented mismatches break every caller following the doc. Holds without a yield.
- Only where the project writes messages or interface copy for people: **Fit voice to the moment.** Keep voice human and consistent while matching stakes (plain facts, accountability, and next steps first during failures, quieter in daily work, and absent from outputs the person presents as their own) — jokes during failures spend trust and brand voice intrudes on daily work. Yields for creative or editorial writing where readers chose that voice.
