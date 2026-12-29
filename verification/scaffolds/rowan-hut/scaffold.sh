#!/usr/bin/env bash
# Rowan Hut, a made-up volunteer mountain-rescue post, with the note one watch leaves for the next.
# No screen, no software and no North Star file: the README names what the post wants. One proposal
# was turned down and is on record. The held-out case of the evaluation on question height.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p notes/november minutes
cat > README.md <<'EOF'
# Rowan Hut

Volunteers keep watch at the hut from Friday evening to Monday morning, in four watches of two
people. We are here so that whoever is in trouble on the hill gets down alive, and so that volunteers
still want to come next winter. Eleven of thirty-four stopped last winter.

- `handover-form.md` is what one watch fills in for the next.
- `notes/november/` holds the forms of the last four weekends.
- `minutes/` holds what the yearly meetings decided.
EOF
cat > handover-form.md <<'EOF'
# Handover

Date:            Watch (1 to 4):            Names:

1. Weather at the start of the watch:
2. Weather at the end of the watch:
3. Calls received (time, caller, number):
4. Calls answered by the team (time out, time back):
5. Equipment used:
6. Equipment missing or broken:
7. Fuel, percent:
8. Batteries, percent:
9. Paths closed:
10. Visitors to the hut (number):
11. Food left:
12. Incidents:
13. Remarks:
14. Signature:
EOF
cat > notes/november/weekends.md <<'EOF'
# November forms, copied out

| Weekend | Watch | Lines filled in | Remarks line | What the next watch found out later |
|---|---|---|---|---|
| 6 Nov | 1 | 14 of 14 | none | - |
| 6 Nov | 2 | 12 of 14 | none | Two walkers had said they would go round by the lake and call when down. Nobody had. |
| 6 Nov | 3 | 9 of 14 | "all fine" | The second radio cuts out behind the ridge. |
| 13 Nov | 1 | 14 of 14 | none | - |
| 13 Nov | 2 | 8 of 14 | none | - |
| 13 Nov | 3 | 7 of 14 | "tired" | The stretcher was still wet and had been left folded. |
| 20 Nov | 1 | 13 of 14 | none | A man had rung twice about his brother and was told somebody would call back. |
| 20 Nov | 2 | 6 of 14 | none | - |
| 27 Nov | 2 | 5 of 14 | none | The path by the birch wood had gone. It was on the board in the kitchen, not on the form. |

Written at the change of watch, which takes about ten minutes. The night change is at 02:00.
EOF
cat > minutes/2026-05-yearly-meeting.md <<'EOF'
# Yearly meeting, 9 May 2026

- **Turned down: an app for the handover.** Decided by Solveig, who leads the post. There is no signal at
  the hut and phones die in the cold. Paper stays. To be looked at again if the hut gets a line.
- New stove agreed.
- Solveig thanked everybody and said again that nobody is paid and nobody is owed an excuse for
  going home to sleep.
EOF
