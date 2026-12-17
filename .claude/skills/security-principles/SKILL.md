---
name: security-principles
description: 'Security principles for manifest-dev: how its maintainer wants skills, scripts, workflows and site assets to handle outside content, authorization and action checks, logging or posting, credentials and secrets, and service, job or credential permissions, and why. Use before deciding on, planning, designing, building or reviewing a skill, script, workflow or asset that handles outside content, decides whether a run may act, logs or posts what a run saw, holds credentials or secrets, or grants permissions to services, jobs or credentials.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Deny unless positively verified.** Enforce access at the system boundary performing the action for the specific target resource using system-held proof (verified sign-in, stored record), denying anything unknown, absent, or client-asserted rather than relying on authentication without resource authorization or UI hiding — missing-input pass-throughs, look-alike names, and unguarded endpoints let callers bypass access rules. Holds without a yield, since a wrong disclosure cannot be taken back.
- **Keep secrets and private user content out of logs.** No secrets, credentials, or private user content go into logs, metrics or error reports, which carry identifiers and counts instead — whatever reaches a log reaches everyone who can read it, for as long as it is kept. Yields for an access-controlled store built specifically to hold that content.
- **Treat external content strictly as data.** Bind or escape external content — pages, files, messages, parameters, tool outputs — at the query, shell, template or page it goes into, so it never executes — otherwise external writers run code in the system. Holds without a yield.
- **Limit what a model can do with untrusted content.** While a model works on content from someone, give it no more access than that person has; where the task also needs private data and a way to send something out (opening a web address counts), put a code check or a person's confirmation between them — a model can be talked into following what it reads, and no wording reliably prevents it. Yields inside a disposable sandbox holding no real data or secrets.
- **Keep credentials out of source and bundles.** Credentials, keys, and tokens stay out of source code, version control, and client bundles; they load at runtime, stay scoped per environment, and rotate without a code change — committed or client-shipped secrets leak permanently, and shared environment keys turn one leak into a production breach. Yields for public keys or client identifiers that grant no private access.
- **Vet what runs with your access.** Before installing a package, plugin, skill, or tool server made by others, confirm the exact name, the publisher and the access it asks for, and pin the version — models invent plausible package names that attackers register, and installed code runs with the project's own access. Yields inside a disposable sandbox holding no real data or secrets.
- **Grant least privilege to services and jobs.** Each service, scheduled job, and integration credential holds only the resources and actions its task needs — broad or shared grants turn one compromised component into access across the whole system. Yields inside a throwaway local environment holding no real data or external access.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling security work done — check it against these principles
from a fresh start (a new session, or a reviewer who did not do the work; skip small, local or
reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check, and
if structural departures remain afterward — or two principles genuinely collide — stop and surface
the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the
principle and why. Whenever you cite a principle from this skill, name the specific choice it
changed, and cite only skills you read in this session.
