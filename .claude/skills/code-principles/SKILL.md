---
name: code-principles
description: 'Code principles for manifest-dev: how its maintainer wants the repository code — tests, scripts, the verify tool and the code skills ship — written and changed, and why. Use before deciding on, planning, designing, building or reviewing code in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Prefer small duplication over mode-flag helpers.** Prefer small duplication over coupling callers that change for different reasons behind shared helpers steered by mode flags — a wrong abstraction grows branches and breaks one caller when another changes. Yields when the duplicated logic encodes one domain rule or invariant that must stay identical everywhere.
- **Keep shared logic pure.** Shared logic works only from what it is handed, the clock included, and hands back what it makes, while effects happen at the entry point that asked for them — such code behaves identically in tests and replays, where an effect would fire for no one. Yields where the effect is itself the behavior being shared.
- **Keep state narrow.** Hold mutable state in the narrowest scope its lifetime needs (return values over mutating caller-owned inputs or module-level state, and locals over long-lived fields) — wide mutable state hides data flow and couples unrelated calls. Yields where in-place mutation is the interface's contract or measured allocation cost demands it.
- **Let the type checker hold.** Narrow, parse, or remodel rather than bypassing the type checker with unsafe casts or catch-all defaults that hide unhandled variants — silencing the compiler turns compile-time guarantees into runtime failures. Yields where an untyped boundary requires one validated cast wrapping an external contract.
- **Check interfaces at their source.** Before building on, copying or documenting an API, option or limit, confirm it in the live schema, the installed version or a real call, or in the provider's current documentation where those do not show it, not from memory, a sibling provider or internal code names — assumed interfaces drop options silently or fail at runtime. Yields when a live integration test already pins it.
- **Match surrounding conventions or replace everywhere.** Follow the existing pattern in surrounding code unless replacing it everywhere — two ways of doing one thing double what every reader must learn. Yields when replacing every site exceeds one safe slice (with tracked follow-up) or for isolated legacy code slated for removal.
- **Test observable behavior, not internals.** Assert caller-observable outcomes through the interface its callers use so a test fails when behavior breaks and survives when only internals change — a test that still passes once the behavior is gone proves nothing, and tests coupled to internals break on refactors. Yields for a unit that has no caller-facing interface yet, which is tested at its own edge.
- **Write concrete, falsifiable test expectations.** Test with concrete inputs and literal requirement-derived expected values (never deriving expectations the way the code derives them or asserting a fixture against itself) — a self-referential test repeats the code's mistakes. Yields where an independent reference implementation serves as the oracle.
- **Run real collaborators; double only outside boundaries.** Test against real internal modules and in-process stores where practical rather than mocking internal collaborators, reserving test doubles for outside boundaries (external services, OS or I/O edges, clocks, randomness, or injected faults) — mocked internals prove the mock's assumptions instead of the system and break on refactors. Yields where the real collaborator is too slow for that test tier (paired with a test on the real path) or cannot run in the test environment (stated as unverified).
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
