---
name: design-principles
description: 'Design principles for manifest-dev: how its maintainer wants the visual and interaction design guidance the plugin ships, and the surfaces it builds for people to look at, done, and why. Use before deciding on, planning, writing, building or reviewing the design skills, their guides and instruments, or a page, canvas or draft a skill renders for a person.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Design from the intended experience first.** Before designing or judging a surface or design guide, write down where the work shows it who it serves, their situation, their top questions, what the project wants from them there, and how the moment should feel, and judge the result against that note — otherwise the surface answers its maker instead of its person. Yields when explicit requirements already settle those answers, or for a change altering none of what the surface answers, wants, or feels like.
- **Ship no house style in design guidance.** Describe how a kind of work is used or what a feeling is made of, never a fixed visual look to apply by kind — house-style catalogs pull unrelated subjects toward one look and override what each subject calls for. Yields when a project's own design system or explicit request names the look.
- **Lead with one primary focus.** Lead each surface with one thing (what the person came for, or what the project wants where it serves the same moment), establishing prominence by quieting competing chrome and using hierarchy over color alone — without one focal point, people take in nothing. Yields when the surface compares equal items side by side.
- **Remove elements that earn no place.** Keep an element only if the person would miss it or it serves the project's aim for that moment; cut or demote everything else — needless elements crowd the surface and feel pushy. Yields for disclosures required by law, contract, or safety.
- **Explain through form before prose.** Communicate what each element is through labels, marks, order, and layout before adding explanatory sentences, fixing confusing surfaces in the interface itself rather than adding copy so first-impression screens hold only what people came for or prose passing this test — people scan and skip instructions. Yields for reading content, offer or pricing framing that addresses switching risk, a brief line beside an unfamiliar term, or disclosures before costly or irreversible acts.
- **Show the main point directly.** Lead with the purpose, answers people need, next step, and any caveat that changes the decision, keeping deeper rationale and secondary detail available on demand — people miss the point when it is collapsed or buried under its rationale. Yields when a summary must stand in for a point too large for the space.
- **Answer every action and state in place.** Show every action as done, in progress, or declined with why, state empty, loading, failed, stale, or partial states in place with the fewest words (never blank space, a lone dash, zero, or a vanished control), and keep error and recovery guidance beside the problem until resolved rather than in a vanishing toast — silence looks broken, zero asserts a value, and timed notices vanish before the person fixes the problem. Holds without a yield.
- **Keep counts consistent and labelled.** Count each quantity one way across adjacent views and show its unit and what it counts on the figure or label — conflicting or unlabelled figures make people guess which to trust. Yields when two figures measure different things, each clearly labelled.
- **Organize around the person's task.** Structure surfaces around the person's activity and mental model rather than internal tables or subsystems — exposing internal wiring forces people to learn the machinery. Yields for admin or diagnostic tools meant specifically for inspecting underlying system objects.
- **Show rendered options for look and flow.** Settle first what a new or reworked surface must do for the people it serves and for the project, then show the owner two or three prototypes, each taken as far as it can go toward that by a different idea, with one recommended; the owner picks one by taste, while what sits inside it, such as where a button goes, is settled for them and listed (routing any capability or cost change to the owner) — many designs reach one outcome equally well, and people judge best by looking. Yields for a part added to or changed within a design that stands, for a one-off page made only to explain something, where the owner leaves the look to the agent, where nobody is there to pick, when the recommended one goes ahead, or when a fixed design specification or explicit request already settles the look and flow.
- **Prototype renderings ship as Artifacts where offered.** Publish disposable reaction drafts (`figure-out` prototypes or render-to-react drafts) as an Artifact page rather than loose `.md` or `.html` files — loose files are hard to open in remote and web sessions, and a page the person can actually look at is the point of rendering. Yields when the session offers no Artifact capability, or when the person asks for the file itself.
- **Build accessible visual surfaces.** Ensure every control works by keyboard, announces a clear screen-reader name, and meets readable contrast and hit-target sizes, showing manual checks for what automated tools miss — an inaccessible surface shuts people out entirely. Yields for a throwaway draft made for reaction, or a change touching none of controls, focus order, semantics, or contrast.
- **Inspect real renders against worst real content.** Check actual renders across target viewports with harsh real content (such as long, empty, numerous, translated, or missing items) and show the check with the change — code and tidy samples hide broken layouts. Yields for a throwaway draft made for reaction, or for fully known, fixed content in a fixed viewport where one render suffices.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling design work done — check it against these principles —
together with any other loaded principles skills — from a fresh start (a new session or reviewer
who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated
context is available; skip small, local, reversible calls and disposable reaction drafts). Fix
what departs unless the person chose the departure, and check only each fix and what it touches
rather than re-sweeping the whole change; only a structural reshape that introduces a shape no
fresh check has seen gets one fresh check, and if structural departures remain afterward — or two
principles genuinely collide — stop and surface the competing shapes or trade-off, naming the
lines involved. Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill, name the specific choice it changed, and cite only skills you read in
this session.
