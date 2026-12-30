---
kind: suite
covers: verification/check_catalog.py, verification/scaffolds/raw-catalog, verification/scaffolds/resume-proof, verification/scaffolds/route-cause, verification/scaffolds/route-unresolved, verification/scaffolds/delivery-options, scripts/native_drive.py, scripts/NATIVE_DRIVES.md, scripts/drive-skill.sh, scripts/walk.sh, scripts/drive-skill-claude.sh, scripts/walk-claude.sh, scripts/lib, tests/test_native_drive.py, scripts/paired_runs.py, scripts/blind_pile.py, verification/paired-runs, verification/principle_loads.py, verification/scaffolds/plain-surfaces-real-size, tests/test_paired_runs.py, tests/test_principle_loads.py, tests/test_blind_pile.py
---
# General-agent evidence and explicit CLI instruments

Free contract checks for provider-independent preparation, copied inputs, actual result validation,
missing-capability decisions and the approved same-host CLI instruments. These checks use fixture receipts; they do not measure model behavior. Actual
behavior cases run through their skill or document recipes.

## How a user reaches it

- `scripts/verify drive model-drives`.
- `scripts/NATIVE_DRIVES.md` describes the native session handoff.

## Scenarios

### contracts
Run: `.venv/bin/pytest tests/test_native_drive.py tests/test_drive_scripts.py -q`
Proves: all host markers use the same general-agent preparation, an incomplete request cannot pass,
wrong or failed results are rejected, source snapshots and per-turn inputs remain bound to their
result, missing agents require a user decision, unapproved or foreign-host fallbacks are rejected, and the retained CLI launch, isolation, evidence and cancellation checks still hold.

### measurement
Run: `.venv/bin/python -m pytest tests/test_paired_runs.py tests/test_principle_loads.py tests/test_blind_pile.py -q`
Proves: historical reference estimates cannot establish measured review work. Explicit overlapping intervals and duplicate child usage count once. Incomplete receipts remain unknown. The three pointer conditions have the same project outside the context file and a named tool call without its result cannot count as a load. A blind pile holds every talk, takes run folders and times out of them, and never holds its own key.

## Gotchas

- Fixture receipts are unit-test inputs, never real model evidence.
- The running host starts the actual general agent. A helper never selects a provider or launches one.
- `general-agent-drive multi-turn`, skill recipes and document walks exercise the real flow.
- The native detailed transcript remains in its host session; local evidence retains the terminal
  replies, model settings, source snapshots and artifacts, with cost and turn-limit gaps explicit.
