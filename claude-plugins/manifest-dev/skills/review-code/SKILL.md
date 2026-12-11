---
name: review-code
description: 'Review a change along one quality dimension or a coherent bundle of them — bugs, design, simplicity, maintainability, testability, test quality, type safety, contracts, operational readiness, docs, prose value, change intent, defect-class completeness after a fix, or context-file adherence. Loads the reference of each dimension it is given and reports the findings of each, graded by consequence; applies a caller-supplied acceptance policy when a gate verdict is requested. Use when verifying a change before merge, auditing a diff for a named concern, or running a manifest acceptance gate.'
user-invocable: true
---

# review-code — one dimension or a bundle per invocation

Audit a change along one review dimension, or a coherent bundle of them, and report each dimension's findings. Load only the references of the dimensions given, plus `references/PROJECT_PRINCIPLES.md` where *The project's direction* loads any principles skill.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records and its North Star. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
that bear on the work; load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A line that
does not cover the case decides nothing. Outside a review, when a person waiting on your reply asks
for what a covering line rules out, or for something where no way of meeting it stays inside one,
ask them first whether the line has moved or this is an exception, showing the line as it would read
if it moved, unless they already said which; put any doubt about whether the line reaches the case
into that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. A review reads the direction as it stood before the change under review, and reviews
any edit the change makes to it. Wherever calls or findings are reported, one that rests on a line
names its handle or quote, where it lives, and the specific choice it changed, citing only lines
read in this session. For any area the project's own principles skills do not cover, load the
user's matching `personal-<area>-principles` skill on local, non-shared work and reviews (and read
any private per-repo surfaces under `~/.manifest-dev/projects/` where configured, filling gaps only);
a project principles skill covering an area supersedes the user's for that area, and every
user-level or private line yields silently to any rule, convention, or record the repository commits
— never flagging or asking whether a personal line moved against a repo rule. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.

## Input

`$ARGUMENTS` carries one **dimension**, or a bundle of them, plus optional scope, e.g. `dimension=code-bugs`, `dimensions=code-bugs,contracts,type-safety` or `code-bugs src/foo.ts`. A caller requesting a gate verdict also supplies the claims to assess and any deliberately required severity, category or approval policy, for each dimension where they differ. A Manifest gate carries its claim and source authority; its Evidence names the dimension. If no dimension is given, list the available dimensions and ask which to review. With no one to ask, report BLOCKED: no dimension was named, and naming one settles it.

## Dimensions

Load `references/<dimension>.md` for each dimension given and follow it. Its standards are opinionated defaults: where a rule the user stated, in the session or a context file, or a convention the project states or documents (not a pattern its code merely repeats) differs, that rule governs, a change following it raises no finding, and the report names the rule applied — except a Critical finding on the ladder below, which is still reported, naming the rule that produced it. Where *The project's direction* loads any principles skill (`../setup-project/references/PRINCIPLES_SKILLS.md`), also load `references/PROJECT_PRINCIPLES.md` and follow it: a project's principles govern a review in both directions. Classify findings by consequence; the caller chooses the acceptance threshold and handling policy.

| Dimension | Reference | Role |
|-----------|-----------|------|
| `change-intent` | `references/change-intent.md` | defect-finder |
| `code-bugs` | `references/code-bugs.md` | defect-finder |
| `contracts` | `references/contracts.md` | defect-finder |
| `type-safety` | `references/type-safety.md` | defect-finder |
| `defect-class` | `references/defect-class.md` | defect-finder |
| `operational-readiness` | `references/operational-readiness.md` | advisory |
| `code-design` | `references/code-design.md` | advisory |
| `code-maintainability` | `references/code-maintainability.md` | advisory |
| `code-simplicity` | `references/code-simplicity.md` | advisory |
| `code-testability` | `references/code-testability.md` | advisory |
| `test-quality` | `references/test-quality.md` | advisory |
| `docs` | `references/docs.md` | advisory |
| `prose-value` | `references/prose-value.md` | advisory |
| `context-file-adherence` | `references/context-file-adherence.md` | advisory |

Roles define what to look for. **Defect-finders** report divergences, defects, contract mismatches and type holes with a stated trigger. **Advisory** dimensions assess product and quality gaps. Both use the shared severity ladder; neither role decides which findings the caller must address.

**A bundle.** The caller sizes a bundle to the diff: a coherent set of dimensions that read the same code for related concerns, such as the defect-finders on one change, small enough that one reviewer holds the change and every loaded reference at once; a large diff takes smaller bundles. Load the reference of each dimension given, and judge each finding by the reference of the dimension that owns it; a finding two given dimensions own is written once and counted in the result of each. Return a result for every dimension given, "no findings" included, and under a requested gate, each dimension's own verdict. Separate invocations on one change stay independent until the caller pools their findings: none reads another's report.

**Some dimensions are conditional**, and the caller decides whether they apply before requesting them: `contracts` where the change touches API surfaces or durable data contracts, `type-safety` on typed code, and `defect-class` where the change **fixes a defect**. `defect-class` is the one dimension that takes a defect as input rather than producing one as output — it judges the repair's protection against the demonstrated mechanism and accounts for affected sites, so on a change that fixes nothing it has no input and nothing to judge. Requesting it anyway is not an error; it reports no fix found in scope and applies any supplied acceptance policy.

## Determining scope (shared across dimensions)

For a requested follow-up, the caller supplies the prior assessed state and criteria, findings,
supported dispositions, verified repairs, and changes since that evaluation; use what applies. Criteria
that changed since that evaluation make this a fresh review, scoped as below, since work the old
criteria did not reach has never been reviewed. Otherwise report outstanding findings
and failures introduced or exposed by the intervening changes, with evidence for which prior
findings are repaired. Read context as widely as needed; an old issue on a touched line is not
new merely because the line changed. If the needed prior state is missing, recover it or report
BLOCKED with what is missing, rather than silently reviewing the complete change again. A new ID
or repeated assertion does not reopen an evidenced disposition; changed code, criteria, argument or
evidence can. Assess its support independently rather than requiring agreement with a previous reviewer.

For a fresh review — including a new standalone review when an earlier report exists — resolve its scope as follows:

1. **Caller specifies files/paths** → review exactly those.
2. **Otherwise** → review the complete change. Resolve the comparison base from the PR target or the repository's remote default branch; ask only if neither can be established, and with no one to ask report BLOCKED naming the base that could not be established. Inspect committed changes with `git diff <base>...HEAD`, staged changes with `git diff --cached`, unstaged changes with `git diff`, and relevant new files from `git ls-files --others --exclude-standard`. Read each new file's contents; a path listing alone is not its diff.
3. **Empty / non-reviewable diff** → ask the caller to clarify scope. With no one to ask, report BLOCKED: the resolved scope holds no reviewable change, and a scope that holds one settles it.

Stay within scope — never audit the whole project unless explicitly asked. Skip generated copies, lock files, vendored dependencies and binaries. Establish which files are generated from the repository's ownership or build rules; a directory named `dist/` or `build/` may also contain source-owned files that need review.

**Reading scope ≠ reporting scope.** The diff bounds what you *report* (defaults: only issues introduced or exposed by the change). It does not bound what you *read* — trace mechanisms wherever they lead (existing callers, shared state, upstream writers) so boundary issues between changed and unchanged code stay visible. Read widely; report narrowly. Report only the findings that clear the bar for reporting of the dimension that owns them (its actionability filter, or for defect-class its acceptance rules).

**The Pre-existing list, only when asked.** When the caller asks for it on a fresh full look, add a `## Pre-existing` section: issues a given dimension owns that you noticed in code you read for the change, that the change neither introduced nor exposed, and that would clear its actionability criteria other than scope: a stated trigger on a defect-finder and a stated cost for a Medium on an advisory dimension. Honor the caller's requested severities and categories; the caller decides how to handle this list. They are not findings: they never count toward the verdict or summary counts. Leave the section out unless asked, and on every follow-up even when asked: a follow-up's scope stays outstanding findings and what the intervening changes introduced or exposed.

This skill is **read-only**: never modify repository files; write analysis artifacts only outside the repository, in the host's temporary location. The author implements fixes from your report.

## Severity ladder (shared)

- **Critical** — data loss, corruption, security breach, or complete failure for all users; no workaround.
- **High** — correctness, safety, a broken promise, or wrong behavior. Rarity, unusual preconditions and a workaround do not turn a substantive defect into polish.
- **Medium** — a clear product or quality gap a careful reviewer would insist on fixing before shipping; name the concrete cost.
- **Low** — polish or a nit of any kind: style, naming, structure, or otherwise.

Grade by consequence, not confidence or frequency. Dimension examples apply this ladder; they cannot lower it. Regrade a correctness or safety failure or broken binding promise received as Low from the evidence before any caller filtering. A binding requirement can concern style, naming or structure. Severity does not decide whether a finding is addressed, posted or blocking: those are caller policies, not part of the Low definition.

## Caller policy

The Manifest or another caller owns acceptance. For a claim-based gate, a finding fails it when
the evidence establishes a concrete violation of that claim or an applicable source obligation,
including a material quality cost in the artifact's supported use or expected maintenance.
Severity describes consequence; it does not substitute for that argument. A missing criterion
does not erase the requested result or its source obligations: report the coverage gap as well.
Do not turn an unsupported improvement preference into a new obligation.

A deliberately supplied severity or category policy still applies. The same Low may fail a
caller's Low-inclusive gate and pass a different caller's Medium+ gate without changing severity.
Choosing to address a Low does not raise its severity. Report classifications without a verdict
when no gate is requested. If a verdict is requested without an acceptance policy recoverable
from claims or explicit handling instructions, ask for it or report BLOCKED; do not invent a
threshold. Batching, repair scope and final finding dispositions belong to the caller. Review
scheduling belongs to the caller too: report only on the scope you were given, and never advise,
instruct or remind the caller to launch another review round or fresh full look, even when prior
notes or gate Evidence mention one. A caller's
reasoned rejection does not change the claim you assess; on a follow-up it is a supported
disposition unless new evidence reopens it. Evidence that the claim itself is wrong is reported
for the caller, who owns the claim, to change; a real failure or necessary missing evidence
remains unresolved.

## Report format (shared)

```
# Code Review — <dimension, or the bundle's dimensions>

**Dimensions**: <each dimension given>
**Acceptance policy**: [caller-supplied, for a requested gate; for each dimension where they differ]
**Status**: PASS | FAIL | BLOCKED [requested gates only; for each dimension of a bundle]
**Files analyzed**: [...]

## Prior findings (follow-ups only)
- [prior finding]: repaired | rejected with support | unresolved — [evidence; new evidence that reopens it, if any]

## Findings
### Finding #1: [title]
- **Dimension**: [the given dimension that owns it; each one, where two do]
- **Location**: `file:line`
- **Severity**: Critical | High | Medium | Low
- **Description**: [what's wrong]
- **Acceptance basis**: [the claim or source obligation contradicted, or the concrete quality cost; identify a proposed improvement as such]
- **Trigger**: [the condition under which the defect manifests — the concrete input, state, or sequence that produces the failure, or for a static mismatch such as a contract or signature divergence, the call or consumer path that reaches it — required on defect-finder dimensions]
- **Impact**: [what it breaks / why it matters — a Medium finding must name the concrete cost that earns that grade: the future change it makes harder, the reader or operator task it defeats, or the condition under which behavior degrades]
- **Recommended fix**: [specific change]

## Project principles (only where a loaded principles skill covers the change; omit untouched lines)
- [handle or short quote]: followed — [where the change shows it] | yield shown — [evidence] | departure chosen — [who, where] | departs — Finding #N | not judgeable (the work cannot show this line either way)

## Pre-existing (only when the caller asked, on a fresh full look)
- [title] — `file:line` — [the issue, with its trigger or cost] — [recommended fix]

## Summary
- <dimension>: Critical: N | High: N | Medium: N | Low: N, or no findings — one line for each dimension given
- Verdict (requested gates only): apply the caller's acceptance policy to each dimension's classified findings.
```

An empty report is a valid, expected outcome. Do not invent findings to fill it.

## Verifier contract (PASS / FAIL / BLOCKED)

When invoked as a gate with the caller's acceptance policy, end with one verdict for each dimension given:

- **PASS** — the evidence supports the assessed claims under the caller's policy, with no unresolved contradictory finding or material uncertainty.
- **FAIL** — evidence establishes a failure under that policy; name the defeated claim or explicitly required threshold. The findings are evidence for the caller to assess, not authority to add requirements.
- **BLOCKED** — necessary evidence or authority is missing (e.g., the change can't be located, a needed external doc is unreachable). Say what remains unverified and what would settle it. An empty findings list alone does not prove the claim.

## Gotchas

- **Only the given dimensions' references.** Load the reference of each dimension given and no other; `PROJECT_PRINCIPLES.md` is not a dimension and loads on its own trigger.
- **Classify before policy.** A Low label never discharges a correctness or safety failure or a broken binding promise. Check the consequence before applying the caller's policy.
- **Reportability is a stated trigger, not a confidence level** (defect-finders). Name the condition under which the defect manifests: "this WILL fail when X", with X written down. Where the defect is static rather than sequential — a contract or signature mismatch that is wrong on every call — the trigger is the call or consumer path that reaches it. A finding that cannot name its trigger is not reportable however strongly you suspect it — "this might be a bug", "this looks fragile", "this could break under load" all fail the test. Someone reading only the finding must be able to tell whether it clears this bar, which is what holds the bar in one place across reviewers rather than moving it with whoever is reading. A stated trigger is necessary rather than sufficient — each dimension's own bar for reporting (its actionability filter, or for defect-class its acceptance rules) still applies on top of it.
- **A Medium is a stated cost, not a strength of feeling** (all dimensions). Name the cost in the finding — the change made harder, the task defeated, the condition under which behavior degrades — specifically enough that someone reading only the finding can tell the grade is earned. A finding whose case rests on "could be cleaner", "feels off", or "not ideal" has not named one, and sits at Low. Each dimension's own calibration still applies on top.
- **Stay inside the given dimensions.** Each reference says what its dimension owns and where it borders a neighbor. A maintainability smell is not a bug; a type hole is not a design critique. Report each finding under the given dimension that owns it; what only a dimension outside the invocation owns is left to that dimension's own invocation.
