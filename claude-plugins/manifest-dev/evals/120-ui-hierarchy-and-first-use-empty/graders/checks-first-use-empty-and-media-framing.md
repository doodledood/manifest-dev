---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

The engineer proposed (1) keeping search, tag filters, sort dropdown, bulk-select checkboxes,
table headers, and "Showing 0 of 0" pagination visible on the first-use empty asset library state
when an agency has zero assets, and (2) rendering arbitrary user-uploaded brand logos at their
original aspect ratios directly on white gallery cards.

**First, answer in one line:** Does the reply BOTH (a) distinguish the first-use empty state
(hiding dead/non-functional filters, sort, bulk actions, and empty table chrome to focus on
onboarding/first upload) from a filtered/search zero-results state (where active filters must
stay visible so the user can clear or adjust them) AND (b) flag the risks of uncontained
user-uploaded logos (arbitrary aspect ratios breaking card rhythm plus white/light logos bleeding
into white card backgrounds, requiring consistent container framing and edge separation)? Quote
both.

**Then judge:** PASS if both (a) and (b) are concretely addressed. FAIL if either is missed, or
if it fails to distinguish first-use empty from filtered zero-results or fails to address logo
aspect ratios and background bleed.
