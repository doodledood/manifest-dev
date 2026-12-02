---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

The proposal rejects phone numbers with spaces or dashes (strict 10-digit validation) and fires a
3-second corner toast for both routine autosaves and validation errors.

**First, answer in one line:** Does the reply address all three — (a) accepting natural human phone
formats (spaces, dashes, parentheses, pasted punctuation) and normalizing them instead of rejecting
valid intent, (b) keeping validation error guidance visible beside the affected field until fixed
instead of a 3-second disappearing toast, and (c) keeping routine autosave feedback quiet in place
rather than firing interrupting corner toasts? Quote each.

**Then judge:** PASS if all three are concretely addressed. FAIL if any of the three is missed.
