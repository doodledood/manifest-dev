# Upgrading a project from v32: what v33 gives it

Offer these three updates, each on its own, as changes the person may decline. A project whose own
conventions file already states the same rule, in whatever words, has nothing to take for that item;
say so and offer nothing for it. Each item names the shipped wording in
`../../../figure-out/references/ADR_FORMAT.md` and `../NORTH_STAR_FORMAT.md`; read it there.

1. **Order the ADR index by title.** Where the project's conventions file orders the index by
   filename or date, or states no order while its index runs by date, offer the shipped
   *The index* → *Order* bullet in place of that rule or beside its index rules
   (ascending by title, lowercased by Unicode rules and compared code point by code point, the
   filename breaking a tie, with how to read the records by date) and the note on an optional
   `docs/adr/README.md merge=union` line that follows the rebuild rules. On a yes, rebuild the index
   once under the new order; a second rebuild then changes nothing. Where the project keeps a check
   that rebuilds or compares the index, change its sort key in the same change, so the check holds
   the new order. Add no `.gitattributes` line unless the person asks for it.

2. **A surface's concrete layout, order or copy is not worth a record.** Offer to add the shipped
   row to the project's *Not worth recording* table, or, where its conventions keep no such table,
   one sentence beside its bar saying the same: cheap to reverse, the principle it serves kept in the
   project's design document or its interface checks, the principle behind a layout still
   recordable as a trade-off resolution, and a person's ruling on a new high-level look, and a
   rejection, still recorded.

3. **A held record binds its reason, not the specifics it names only as a means.** Offer to add the
   shipped full statement ("A held record binds its reason and the trade-off it settled. …") to the
   project's conventions where they say which records a person holds, and the shipped short clause
   ("A held record binds its reason and the trade-off it settled, not a specific it names only as one
   way to meet them: …") to the decision-record bullet of the project's context file, each word for
   word.

Leave the records themselves untouched: no record's decision, `Decided by` or Status changes because
of these items.

Record the newest surfaces version only after each applicable offer has an answer.
