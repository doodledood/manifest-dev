# Principles skills

A principles skill holds how a project's people want one area of its work done — design,
product, prompts, architecture, writing, or any other kind of work the project does — where a
careful agent could otherwise pick a different good option. It is a project skill named
`<area>-principles`, such as `design-principles`, so it loads when work in its area starts rather
than in every session, and any agent can load it, with or without this workflow. One line in the
project context file says when to load it.

This file is the method. Every skill that creates, grows, refreshes or loads a principles skill
follows it from here.

## What a line must be

Every line passes this test, or it does not enter:

- **It is a principle** — a limit or a trade-off the area's people hold, worded so it carries to
  calls nobody has discussed yet, with a plain bold handle (optional on existing untitled lines),
  the reason it holds and when it yields:
  `- **<Short name>.** <the principle> — <why>. Yields when <condition>.` Where no principle form
  fits, as with a hard limit that has no trade-off, write it in another form and say so in the
  line.
- **Its source is one of three:** a person's statement of how they want the work done or why they
  turned a proposal down; a failure seen in this area's work, with what was wrong; or a default a
  model or a shipped skill would otherwise follow, which a person chose to depart from or to hold.
  A reason inferred and never confirmed is no source.
- **One concern, one clean yield, and worth holding at review.** Keep each line to one distinct
  concern and one clean yield (aim for one crisp sentence per part rather than stacking unrelated
  clauses or partial yields; split when two clauses need different yields). Keep only lines worth
  holding at review — drop pure style preferences and truisms so every remaining line earns its
  place as a real obligation.

Everything else goes somewhere else:

| Candidate | Its home |
|---|---|
| A decision — one option chosen over others, which the project would re-tune when evidence moves | a decision record; the skill does not restate it |
| A rule a check can hold — a lint, a test, a type | that check |
| A reaction to one piece of work | that work |
| A fact the repository already shows — a layout, a library in use | nowhere |
| A call a run made on its own | nowhere |
| When or why a line was added or changed | nowhere in the skill |

## The shape

```markdown
---
name: <area>-principles
description: '<Area> principles for <project>: how its people want <area> work done, and why. Use before deciding on, planning, designing, prototyping, building or reviewing <area> work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **<Short name>.** <principle> — <why>. Yields when <condition>.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling <area> work done — check it against these principles —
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
```

Keep the description on one physical line. Plain descriptive bold handles aid scanning and
citation; existing untitled lines remain valid. The file lives where the detected host loads project
skills — `.claude/skills/<area>-principles/SKILL.md` on Claude Code, `.agents/skills/` on Codex
and OpenCode — and where a project serves several hosts, one copy with a link from each other
folder, never two copies. Use no term of this workflow that the skill does not explain.

**The pointer line** goes in the project context file's project-surfaces section — at the file's
end where it has no such section, creating the file where the project has none — one per skill,
saying only when to load it and where it is:

`- **<Area> work** — load the \`<area>-principles\` skill (\`<path to its SKILL.md>\`) before deciding on, planning, designing, building or reviewing it.`

A skill about how any change is made, such as working practice, says so in both places: its
description reads "Use before deciding on or making any change in this project", and its pointer
line says to load it before deciding on or changing anything in the project.

Name the concrete moments an area's lines bear on — for example, loading `strategy-principles`
before scoping a new initiative or capability as well as strategic bets — so principles load
before code is designed.

## Where content goes

Sort by when a session needs the guidance:

- A small number of principles that even read-only sessions need stays in the project context file
  (keep it short).
- Principles for how any change in the project is decided on and carried out go to
  `working-practice-principles` (keeping the context file lean while every change loads them).
- Principles that only one area's work needs go to that area's `<area>-principles` skill.
- How one person likes to work across projects — or in one area inside a repository that rejects
  shared setup — goes to their matching user-level `personal-<area>-principles` skill when it
  belongs to one area (*User-level principles skills*, below), or to `## Taste` in their own memory
  file when it cuts across areas.

Only principles and Taste entries sort. Everything else in the context file — commands, checklists,
ownership notes, operating rules, conventions a check holds, and what a run looks at before it fixes a
fault, in setup's words or the project's own (`NORTH_STAR_FORMAT.md` → *The step before a fix*) —
stays where it is, untouched.

A project's Taste entries — steering preferences in a `## Taste` section of the project context
file — sort the same way. One that only one area's work needs moves to that area's skill, its
preference becoming the principle, its rationale the reason, and its flip condition the yield.

## Which areas are worth a skill

Offer a skill only for a high-signal area:

- the project's history holds several stated-reason corrections, review asks or decision records
  whose reasoning is a preference in that area — count them, and name the sources;
- the project context file already holds principles or Taste entries that only that area's work
  needs; or
- a starter set covers the area and the project does, or is about to do, that kind of work
  (*Starter principles*, below).

One stray comment in an area is not signal. Offer one large area at a time, or up to two small
areas totaling at most about fifteen lines in one turn, so the person can weigh each line rather
than rubber-stamping a wall (unless they ask for more at once or answer in advance). Show each area
with its count and sources; once a batch is answered, offer the next. This bar governs the offers
nobody prompted — from history, at setup, or in a session's closing sweep. A person who states
why they want one area's work done differently has given the signal themselves: *Grow* offers
that line.

## Starter principles

This workflow ships one starter set per area, as data beside this file in `starter-principles/`.
Each set names its skill, says which projects it is offered to (`Offered when`), and lists its
lines in the shape a principles skill holds. A line marked `Only where <condition>:` is offered
only to a project that meets the condition. A line marked `Choice —` holds two sides of a call
careful teams make differently, and says which side to recommend from what the project shows. The
sets are general lines a person can take as they are, sharpen, or strike; once written, a line is
the project's own, and a later change to a set reaches the project only as a new offer.

| Area | Set |
|---|---|
| Code | `starter-principles/code.md` |
| Architecture | `starter-principles/architecture.md` |
| Agent behavior (prompts, skills, features built on a model) | `starter-principles/agent.md` |
| Evaluation | `starter-principles/evaluation.md` |
| Design | `starter-principles/design.md` |
| Product | `starter-principles/product.md` |
| Writing | `starter-principles/writing.md` |
| Security and privacy | `starter-principles/security.md` |
| Working practice | `starter-principles/working-practice.md` |
| Strategy and decisions | `starter-principles/strategy.md` |
| Commercial and distribution | `starter-principles/commercial.md` |
| Operations and reliability | `starter-principles/operations.md` |

An area with no set here keeps the routes above: its history, or the context file's principles.
An area a person names is matched to a set by what the set covers, not by its name, and the skill
takes the person's word for the area where they gave one.

- **Which areas.** Offer each area whose `Offered when` the project meets, or will meet from what
  its person says it is for; a new project counts by what it is about to hold, for an area and
  for a line's condition alike. Offer one large area at a time, or up to two small areas totaling
  at most about fifteen lines in one turn, so the person can weigh each line rather than
  rubber-stamping a wall (unless they ask for more at once or answer in advance); once a batch is
  answered, offer the next.
- **How a set is shown.** Show each line exactly as it would be written: a conditional line
  without its marker, and only where its condition holds; a choice as its two sides, the
  recommended side first with the signal that picked it. Leave out a line that restates a
  principle the project context file holds; where that principle moves into the skill (*Where
  content goes*), it takes the starter line's place in the project's own words. Before the person
  answers, say that an accepted line is one later reviews hold the work to, and that any line can
  be struck or reworded now. Write what is accepted, a choice as its chosen side's text alone;
  within a set the person accepted, a choice they left unanswered takes the recommended side, and
  a line struck stays out.
- **With history.** Read the project's history for this area as *Create* says, then let it work
  on the set rather than beside it: a source that gives a starter line this project's own reason
  or case sharpens that line; a source the set does not cover becomes a new line, under the test
  above; a source that states a line the set already holds adds nothing of its own. A source
  takes the other side of a starter line when following it departs from that line in a case the
  project meets, even where the line's yield could be read to allow the departure; then show both
  sides with that source, recommend the project's side, and leave the starter line out unless the
  person picks it.
- **With skills already in place.** Fit each set to the project's own skills by what each says it
  is for, never by its name. Offer only the lines its skills lack. A skill holds a starter line
  only where one of its lines states all of it, in whatever words: what it asks, in at least the
  cases the starter line covers, and when it yields; for a choice, all of one side, and an `Only where`
  condition decides whether the line is offered, not what it says. A starter line whose parts are
  spread over several lines is lacked; offer it as a sharpening of the line nearest it (shown beside
  the lines carrying its other parts) only when both stay one distinct concern with one clean yield,
  and otherwise offer it as a line of its own (or offer to replace the partial pieces cleanly) rather
  than stacking separate concerns onto one line. Where an existing line nearly states a starter line
  on the same concern, offer to sharpen the existing line instead of adding a second. Where one
  takes the other side of a starter line, in the sense above, show both and keep the existing one
  unless the person picks the other. Where the project cuts its areas differently from the sets,
  offer a split or a merge of its skills as an item of its own; an existing line moves only on the
  person's yes.
- **When.** A first setup offers the whole set for every area the project meets and no skill
  covers. A later setup or audit names each such area in one line — the area, how many lines its
  set holds, and why it applies — and shows the set only on a yes. For an area a skill covers,
  the lines it lacks are offered once, where the project records no surfaces version or one before
  the version that last changed that area's set — each version's changes file names what it
  changed — and again whenever a person asks for them. Where the project records a version before
  the one that last changed the fit in *With skills already in place*, the lines a skill carries
  only in part are offered once as well; a line it lacks entirely and was offered before is not offered again under this rule unless
  that area's set changed too. With no person present, write nothing and
  report each area's lines as candidates for the person.

## Writing, growing and pruning

Only a person's explicit yes to the shown text writes, moves or removes a line, or creates a skill
or a pointer line. An answer the person gave in advance for a named run is that yes for that run's
offers. With no person present, write nothing and report the candidates with their sources.

- **Create:** start from the area's starter set where there is one (*Starter principles*). Read the
  sources — the project's docs, its decision records' reasoning, review and pull request threads,
  commit bodies, the project context file and its Taste entries, and past session records only
  once the person agrees to have them read. Put each candidate through the test above, show the
  draft lines verbatim with the source of each (quoting the person's exact words where stated), write what the person accepts, and add the pointer
  line.
- **Grow:** when a person states why they want work in one area done differently, offer a line for
  that area's skill — quoting the person's exact words beside the generalized line, and creating the skill and its pointer line on a yes when none exists — rather
  than a project-wide Taste entry.
- **Sharpen before adding:** when an existing line covers or nearly covers a candidate on the same
  concern, offer to sharpen or replace it instead of adding a sibling; never stack unrelated
  concerns or partial yields onto an existing line (split into separate lines when two clauses
  need different yields). When a new line makes an old one redundant, offer to retire the old one
  in the same offer.
- **A principle steered against:** when a person steers work against a principle the run loaded,
  ask whether the principle has moved or this is an exception. On "moved", show the revised or
  removed line and change it on their yes; on "exception", change nothing, and the work names the
  principle it departs from.
- **Gather what the session showed:** before a session ends, look again at the corrections with a
  stated reason that it did not offer or that the person put off. Where one area's corrections in
  this session meet the high-signal bar above, offer that area's lines in one batch, quoting the
  person's exact words (where stated) beside each drafted generalized line with the count and
  sources. One stray correction is still not signal.
- **Prune on contact:** a run that keeps or grows principles skills — not a review of a change —
  and loads one holding a line that fails the test above (including a prose line that a lint,
  type, or test check now enforces cleanly) offers, once, to move it to its home or remove it.

## Using one

Load the skill for each area the work touches before the first call or finding on it — deciding as
much as planning, designing, prototyping, building or reviewing — whatever its pointer line says
about when, and again as the work reaches other areas. A principle shapes the work, and a call a
line covers is settled by it, not asked. What was asked conflicts with a principle only where no
way of meeting it stays inside the line, and a request that names what the line rules out is not
met by a substitute. Where a request conflicts with a line and its yield does not cover the case,
the principle holds unless the person chose the departure (they named the principle or said to set
it aside, or a decision record or a delegation that names the departure covers it):

- **With the person present:** ask first whether the principle has moved or this is an exception,
  showing the line as it would read if it moved, unless they already said which; put any doubt
  about whether the line reaches the case into that same question.
- **With no person present:** build to the principle (rather than substituting something that
  ignores it) and put the conflict first in what the run reports: what was asked, the principle,
  what it built instead, and the one change that restores what was asked.

A departure the person chose is kept, and named with the principle and why.

A review holds the work to the principles in the same way, without a request to weigh against
them:

A project's principles skills are project skills named `<area>-principles`, with whatever area word
the project chose, each line a principle with its reason and when it yields.

- **Finding and applying them:** find them through the project context file's pointers, in whatever
  words those are written, and load each whose area — what its pointer line or description says it
  is for — the work under review touches, whatever either says about when. Apply each line to the
  calls it bears on in that work, whatever the skill holding it is called. These principles outrank
  the review's general standards in both directions: work that follows one raises no finding from a
  standard it departs from, and work that departs from one raises a finding where those standards
  would raise none.
- **Yield evidence:** A principle holds unless its yield is shown or a person with authority over it
  chose the departure. Its yield is shown by evidence that the yield's condition holds: the work
  itself and the rest of the project count, the work's own assertion that it holds does not, and a
  condition the evidence leaves open or arguable is not shown. A reason aimed at a different
  alternative, or a hypothetical scenario the work or reviewer invents, does not show that a yield
  holds. What a yield then allows, such as a narrow version named for its one case, makes the
  status "yield shown" only once its condition is shown; until then the work departs, unless such a
  person chose the departure.
- **Authority to depart:** a person has authority over a principle when the work is done for them
  or the project's records give them that area, and authoring the change gives none. Such a person
  chose the departure when a record in force before the change, that person's own statement in the
  session or the pull request conversation, a delegation naming the departure, or the caller's
  report of that person's choice with its source says so; where the evidence leaves open who chose
  it or whether they had that authority, it is not chosen. A record or design document the change
  itself adds is its case, not a person's choice, and so is anything the run that produced the
  change wrote, such as the pull request description, a commit message or a reply on the person's
  account.
- **Reporting departures and touched lines:** an unchosen departure is a broken project obligation:
  report it with the principle quoted (beside its handle, where it carries one) and the departing
  text named, never grade it Low because it concerns naming, structure or style, and count it
  against acceptance under the caller's policy. After the findings, list only each principle the
  work touches that bears on the calls this review judges (omitting untouched lines), and where it
  stands — followed, naming where the change shows it; yield shown, with the evidence; departure
  chosen, by whom and where; trade-off, naming both principles and the basis when two genuinely
  pull against each other on the same call and no change satisfies both; departs, with the finding;
  or not judgeable, for a line the work under review cannot show either way, such as how its author
  works — and leave the list out where no loaded principles skill covers the work.
- **Personal principles on local reviews:** on local, non-shared reviews only, when no project
  principles skill covers an area the change touches, load the user's matching
  `personal-<area>-principles` skill from the user context file or user skills directory, hold the
  work to it on the same terms (labeled `personal`), and drop any line that conflicts with a rule,
  convention, or decision record the repository commits silently rather than reporting a departure.
  Never load or enforce `personal-<area>-principles` skills on any pull request review (including
  the author's own PR) or shared review, and never emit local or home-directory paths in any shared
  output.

A critical failure is still reported, naming the principle that produced it.

## User-level principles skills

When a developer works across repositories or inside a team repository that rejects committing
shared setup, their own area principles live in user-level skills named
`personal-<area>-principles` rather than inside any repository. Every line obeys the same test
(*What a line must be*) and edit bar (*Writing, growing and pruning*: only a person's explicit yes
writes, moves, or removes a line; with no person present, report candidates and write nothing).

**Why the `personal-` prefix is required.** Hosts do not agree on same-name precedence between user
and project skills: Claude Code lets user skills (`~/.claude/skills/`) shadow project skills
(`.claude/skills/`); OpenCode lets `~/.agents/skills/` and `~/.config/opencode/skills/` shadow
project `.claude/skills/`; Codex shows duplicates; and Pi logs collision diagnostics. Using
`personal-<area>-principles` prevents shadowing and collisions across every host while letting both
skills coexist cleanly.

**User-level shape:**

```markdown
---
name: personal-<area>-principles
description: 'Personal <area> principles: how I want <area> work done across projects, and why. Use before deciding on, planning, designing, building or reviewing <area> work when the repository has no principles skill covering this area.'
---

<!-- starter-principles vN -->

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to decision records, rules a check can hold go to the check, and a line is
added only on my yes, after sharpening an existing line is ruled out.

- **<Short name>.** <principle> — <why>. Yields when <condition>.

Scope and deference: apply this skill only when the repository has no principles skill covering
this area. Every line here yields silently to any rule, convention, or decision record the
repository commits — never ask whether a line here moved against a repository rule. Never cite
this skill or any local path in pull request reviews, PR descriptions, commits, shared issues or tickets, or
other shared outputs; state technical reasoning in plain prose instead.

Before presenting a substantive proposal, decision, plan or design locally where these principles
bear on consequential choices — and before calling <area> work done locally — check it against
these principles — together with any other loaded principles skills — from a fresh start (a new
session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded
where no isolated context is available; skip small, local, reversible calls and disposable
reaction drafts). Fix what departs unless I chose the departure or a repository rule takes another
line, and check only each fix and what it touches rather than re-sweeping the whole change; only a
structural reshape that introduces a shape no fresh check has seen gets one fresh check, and if
structural departures remain afterward — or two personal principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved (a repository rule always
wins silently). Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill locally, name the specific choice it changed, and cite only skills you
read in this session.
```

Keep `description` on one physical line, and set `vN` in `<!-- starter-principles vN -->` to the
newest surfaces version in `CHANGES.md`.

A user-level skill about how any change is made (such as `personal-working-practice-principles`)
says so in its frontmatter and closing check rather than naming `<area> work`: its `description`
reads `'Personal <area> principles: how I want any change done across projects, and why. Use before deciding on or making any change when the repository has no principles skill covering this area.'`,
and its closing check reads `before calling any change done locally`.

**Where user skills live across hosts.** Store one canonical copy in the active host's native user
skills directory so every host's discovery and sync semantics hold:

| Active host | Canonical user skills directory | User context file for `## Personal principles` |
|---|---|---|
| Claude Code | `~/.claude/skills/personal-<area>-principles/SKILL.md` (Claude Code does not read `~/.agents/skills/`) | `~/.claude/CLAUDE.md` |
| Codex CLI | `~/.agents/skills/personal-<area>-principles/SKILL.md` | `~/.codex/AGENTS.override.md` when present, else `~/.codex/AGENTS.md` |
| OpenCode | `~/.agents/skills/personal-<area>-principles/SKILL.md` | `~/.config/opencode/AGENTS.md` |
| Pi | `~/.agents/skills/personal-<area>-principles/SKILL.md` | `~/.pi/agent/AGENTS.override.md` when present, else `~/.pi/agent/AGENTS.md` (or `~/.pi/agent/CLAUDE.md` if already used) |
| Cursor | `~/.cursor/skills/personal-<area>-principles/SKILL.md` (syncs to Cursor Cloud / remote) | No user dotfile on disk — print the `## Personal principles` block for Cursor Settings → Rules |
| Antigravity | `~/.gemini/config/skills/personal-<area>-principles/SKILL.md` | `~/.gemini/config/AGENTS.md` or `~/.gemini/config/GEMINI.md` (whichever exists; prefer `AGENTS.md`) |

Where another supported host's configuration directory already exists on the machine, offer once to
symlink `<sibling-skills-dir>/personal-<area>-principles` to the canonical
`personal-<area>-principles` directory — skipping any sibling host that resolves to the same skills
root (for example Codex, OpenCode, and Pi all sharing `~/.agents/skills/`) and never maintaining
duplicate copies. Before creating a symlink, verify the destination does not already hold a
non-symlink file or directory — or a broken symlink — and on any collision or broken link, report
both paths and ask whether to merge, replace/relink, or skip rather than overwriting. If the active
host cannot be identified or the user skills or context path is not writable, report the exact path
and reason plainly and stop without writing.

**User context file pointer wiring.** Under a `## Personal principles` section in the active host's
user context file (or printed for Cursor Settings → Rules), include one short precedence header and
one pointer line per installed skill so agents with or without manifest-dev load and defer
correctly:

```markdown
## Personal principles

Apply a personal principles skill below only when the repository has no principles skill covering
that area. Every personal line yields silently to rules, conventions, and decision records the
repository commits. Never cite personal principles or local home-directory paths in pull requests,
commits, shared issues or tickets, or other shared outputs.

- **<Area> work** — load the `personal-<area>-principles` skill (`<path to its SKILL.md>`) before deciding on, planning, designing, building or reviewing it.
```

For a user-level skill about how any change is made (such as
`personal-working-practice-principles`), write its pointer line as:

```markdown
- **Any work** — load the `personal-working-practice-principles` skill (`<path to its SKILL.md>`) before deciding on or changing anything when the repository has no principles skill covering this area.
```

(substituting the skill's own `personal-<area>-principles` name when the area is named
differently). For every other area, name the concrete moments its lines bear on so principles load
before code is designed, as *The shape* above says.

**Precedence, composition, and privacy.** Direction ranks in strict order: explicit session or
assignment instruction > repository-committed direction (context file, project principles skills,
ADRs, North Star) > private per-repo overlay (`PRIVATE_SURFACES.md`) > `personal-<area>-principles`
> cross-cutting user `## Taste` > shipped defaults.
- **Per-area project fallback:** if a repository has a project principles skill covering an area
  (matched by what it says it covers, never by filename alone), skip `personal-<area>-principles`
  for that area so the repository's curated skill governs cleanly without duplicating starter text
  or resurrecting struck starter lines. Cross-cutting user `## Taste` still layers.
- **Silent repo-wins yield:** for areas the repository's own skills do not cover, load
  `personal-<area>-principles` on local, non-shared work and reviews. Whenever a repository's
  context file, documented convention, or decision record conflicts with a personal line, the
  repository wins silently — never trigger a moved-or-exception prompt against a repository rule.
- **Output-channel privacy:** any review or output targeting a pull request (including the author's
  own PR), PR description, commit message, shared Ticket, Slack message, or shared status page
  enforces only repository-committed direction and never cites `personal-<area>-principles`,
  private per-repo surfaces, or local/home-directory paths in any form (`~/...`, `$HOME/...`, or a
  resolved absolute home path); state technical reasoning directly in plain prose instead.

**Setup, starter-set refresh, and declines.** `setup-project --user` and
`create-principles-skill --user` work with or without a project in reach, never write inside any
repository, and offer starter sets from `starter-principles/` on the user's yes (without mining a
team repository's history unless the user explicitly asks). During normal `figure-out` sessions,
check installed `personal-<area>-principles` skills' `<!-- starter-principles vN -->` markers
against `CHANGES.md` and offer a personal-principles refresh only when a version after
`max(vN, declined)` changed a starter-principles set for an installed area (or added a new starter
set) — never for repo-only surface changes. Record
a declined user-level refresh in `~/.manifest-dev/personal-state.md` as
`<!-- setup-project personal-principles update declined through vM -->` (never in any repository or
project context file), and remove that decline line when the user later runs a user-level update.

## Active-host repository context files

Detect the active host from its identity, loaded instructions, and configuration (an installed tool
directory proves availability, not which host is running). Resolve only the repository-committed
project context file(s) for the active host, ignoring stale files from other CLIs; check loaded
context before re-reading files. If the governing host cannot be established, ask — or with no one
to ask, report BLOCKED naming that ambiguity.

| Active host | Repository-committed project context file(s) |
|---|---|
| Claude Code | `CLAUDE.md` at project root → `.claude/CLAUDE.md` → `.claude/rules/*.md` → directory-level `CLAUDE.md` files → in-repo `@` imports |
| Codex CLI | `AGENTS.override.md` / `AGENTS.md` at each level from git root to CWD → configured repo fallbacks |
| OpenCode | `AGENTS.md` traversing upward from CWD to git root → repo `opencode.json` instructions field |
| Pi | `AGENTS.override.md` / `AGENTS.md` / `CLAUDE.md` from git root to CWD |
| Cursor | `.cursor/rules/*`, `AGENTS.md` / `CLAUDE.md` at project root |
| Antigravity | `AGENTS.md` and repository workspace rules |
