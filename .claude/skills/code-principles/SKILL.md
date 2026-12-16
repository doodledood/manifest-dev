---
name: code-principles
description: 'Code principles for manifest-dev: how its maintainer wants the repository code — tests, scripts, the verify tool and the code skills ship — written and changed, and why. Use before deciding on, planning, designing, building or reviewing code in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Reshape resisting code first.** When the code a change must build on resists it, a separate step reshapes that code first without changing its behavior, held by tests, as part of what the change owes, and the change follows — work layered on a tangle inherits the tangle, and a step that changes no behavior is easy to review. Yields when that code is not expected to change again.
- **Keep modules deep.** A module offers a small interface over a substantial job — callers have little to learn and much to gain, and a later change touches one place instead of several. Yields for a module whose job is to expose a whole interface it does not own, such as a client for an outside service.
- **Prefer small duplication over mode-flag helpers.** Prefer small duplication over coupling callers that change for different reasons behind shared helpers steered by mode flags — a wrong abstraction grows branches and breaks one caller when another changes. Yields when the duplicated logic encodes one domain rule or invariant that must stay identical everywhere.
- **Keep shared logic pure.** Shared logic works only from what it is handed, the clock included, and hands back what it makes, while effects happen at the entry point that asked for them — such code behaves identically in tests and replays, where an effect would fire for no one. Yields where the effect is itself the behavior being shared.
- **Keep state narrow.** Hold mutable state in the narrowest scope its lifetime needs (return values over mutating caller-owned inputs or module-level state, and locals over long-lived fields) — wide mutable state hides data flow and couples unrelated calls. Yields where in-place mutation is the interface's contract or measured allocation cost demands it.
- **Let the type checker hold.** Narrow, parse, or remodel rather than bypassing the type checker with unsafe casts or catch-all defaults that hide unhandled variants — silencing the compiler turns compile-time guarantees into runtime failures. Yields where an untyped boundary requires one validated cast wrapping an external contract.
- **Verify external capabilities before mirroring patterns.** Before copying a parameter, client option, or protocol shape from one host, CLI, provider, or service to another, verify that the target actually supports and forwards it — assumed parity silently drops options or fails at runtime. Yields when the contract is already pinned by a live integration test.
- **Match surrounding conventions or replace everywhere.** Follow the existing pattern in surrounding code unless replacing it everywhere — two ways of doing one thing double what every reader must learn. Yields when replacing every site exceeds one safe slice (with tracked follow-up) or for isolated legacy code slated for removal.
- **Test observable behavior, not internals.** Assert caller-observable outcomes through the interface its callers use so a test fails when behavior breaks and survives when only internals change — a test that still passes once the behavior is gone proves nothing, and tests coupled to internals break on refactors. Yields for a unit that has no caller-facing interface yet, which is tested at its own edge.
- **Write concrete, falsifiable test expectations.** Test with concrete inputs and literal requirement-derived expected values (never deriving expectations the way the code derives them or asserting a fixture against itself) — a self-referential test repeats the code's mistakes. Yields where an independent reference implementation serves as the oracle.
- **Pair negative tests with positive ones.** Pair any "never happens" test with a positive case exercising the real path — one-sided negative checks still pass when the behavior never runs. Yields for a pure rejection invariant with no positive counterpart.
- **Show the bug failing before the fix.** A bug fix comes with a test seen to fail on the code before the fix for the predicted defect itself (not a setup or syntax error), and that failing run is shown with the change — the failing run is the evidence that the cause was understood. Yields when no automated test can reproduce the bug; then it is reproduced in a real run, and that run is shown.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling code work done — check it against these principles from
a fresh start (a new session, or a reviewer who did not do the work; skip small, local or
reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check, and
if structural departures remain afterward — or two principles genuinely collide — stop and surface
the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the
principle and why. Whenever you cite a principle from this skill, name the specific choice it
changed, and cite only skills you read in this session.
