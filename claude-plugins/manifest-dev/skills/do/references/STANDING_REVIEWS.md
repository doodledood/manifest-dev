# /do: standing reviews and user-facing exercise

Built-in review and user-facing verification obligations that `/do` applies automatically based on
what the finished change actually touches, without needing boilerplate review gates stamped into the
Manifest.

**Disposable draft exemption.** A pure disposable draft made only to get a person's reaction — kept
outside the project's files — owes none of the standing reviews or exercises below; its Deliverable
owes only reaching that person with the question it poses. When a Manifest carries both a disposable
draft and real deliverables, apply the rules below to the non-draft work only.

**Scope and omission boundaries.** Trigger only the checks whose surface the change actually
touches. Honor plain-language scope boundaries and overrides in the Manifest (such as no code
change, no UI change, or a source-authorized scope limit) and audited `ASM-*` bearer-test omissions
for advisory dimensions (never omitting defect-finding dimensions). When a Manifest scopes the run
strictly to work added on top of an inherited diff (such as a `--babysit` PR-tending Manifest),
scope standing reviews only to substantive edits the run itself added without re-judging the
inherited diff or triggering feature-level journeys or design audits on inherited surfaces. Never
invent review bars the Manifest or project direction does not support.

## Triggered standing obligations

1. **Code diff (`REVIEW:code`)** — whenever the change edits executable code, scripts, schemas,
   tests, or configuration affecting runtime behavior: activate `review-code` across the applicable
   dimensions for the change — defect-finding (`change-intent`, `code-bugs`, plus `contracts` when
   calling or changing external/internal APIs, public interfaces, service boundaries, or durable
   data contracts; `type-safety` on typed languages; and `defect-class` whenever the change fixes a
   defect) and applicable advisory dimensions (`operational-readiness`, `code-design`,
   `code-simplicity`, `code-maintainability`, `code-testability`, `test-quality`, `docs`,
   `prose-value`, `context-file-adherence`, excluding only an advisory dimension whose Manifest
   `ASM-*` records a missing future-activity bearer as a fact). Keep coverage broad; how many
   reviewers, passes, or contexts to run is yours. Ask `review-code` once per full look for
   *Pre-existing* issues (Medium+, or Low when a hard claim requires it) per `../SKILL.md`.
2. **Runnable user-facing feature (`REVIEW:journeys`)** — whenever the change adds or reworks a
   feature with a runnable surface a person uses (a page, an app, a CLI command, an interactive
   flow — never a library, internal API change, or pure refactor nobody meets directly), satisfy
   both:
   - **Behavioral exercise:** run the new or reworked path end-to-end and assert its real outcome
     (preferring a durable integration test that boots and drives the path, or a live exercise when
     none fits; return BLOCKED rather than silently passing from code inspection when the surface
     cannot boot).
   - **Journeys driven as the person:** have an evaluator drive the built feature as the person it
     is for through journeys the evaluator derives itself from that person and this feature — how
     they first arrive from outside, how they come back, what goes wrong, and the journeys specific
     to this feature (its modes and settings, several of a thing or none) — recording concrete
     evidence per journey of what the person met, rather than exercising only the Manifest's named
     cases or a fixed checklist.
3. **Rendered visual UI (`REVIEW:design`)** — whenever the change creates or modifies something a
   person sees and judges (screens, pages, decks, rendered documents, emails, games — not Markdown
   prose or prompts): activate `review-design` against real rendered and interactive evidence in the
   artifact's actual medium, passing any *Intended Experience* lines, saved feature specs, genre,
   pinned references or mocks, and render setup the Manifest supplies. Return BLOCKED rather than
   passing from source inspection when the surface cannot be rendered.
4. **Prompt, skill, or agent diff (`REVIEW:prompt`)** — whenever the change creates or modifies LLM
   prompts, skills, references, or agent instructions: activate `review-prompt` (or, when
   `review-prompt` is unavailable, assess against its standard — goal clarity, source provenance of
   every line, zero contradicting rules, edge/empty-input behavior, and consumer fit) together with
   `review-code` dimension `change-intent`.
5. **Prose deliverable (`REVIEW:writing`)** — whenever the Manifest produces standalone prose
   (documentation, guides, specs, blog posts, marketing copy): activate `review-writing` using the
   Manifest's `Register:` (`docs` or `voice`; infer the dominant register when omitted), and verify
   factual accuracy against named sources or measurements, audience fit for the named reader, and
   `AUTHOR_VOICE.md` when the project keeps one.
6. **Uncovered touched area principles (`REVIEW:principles`)** — every repository-committed
   principles skill (`<area>-principles`, `../../setup-project/references/PRINCIPLES_SKILLS.md`)
   for an area the work touches (plus local `personal-<area>-principles` on local, non-shared work
   only when no repo skill covers that area)
   must be checked against the finished work. Artifact-level skills ride the activated review skills
   above (`review-code`, `review-design`, `review-writing`, `review-prompt`); any touched area
   principles skill those reviews do not cover (such as process areas like product, strategy,
   evaluation, or working practice) receives a bounded independent check of its own naming what was
   reviewed against those lines.

## Completion and recording

Every triggered standing review follows `../SKILL.md`'s review-completion rule: one look at the
finished change by a context that did not write it (or, where the host offers none, by the run
saying so) leaving nothing open at the applicable bar, with each finding fixed and its fix checked
or rejected with a reason. Re-reviewing settled work is not owed. Carry each triggered standing
obligation's verdict and concrete evidence into the execution log and terminal report alongside
`OUTCOME`, `SCOPE`, and the Manifest's own gates.
