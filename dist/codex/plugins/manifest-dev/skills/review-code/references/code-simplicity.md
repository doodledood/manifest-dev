# Code-simplicity review

Find code whose implementation complexity exceeds problem complexity — over-engineering, premature optimization, and cognitive burden that make code harder to understand than the problem requires.

**The questions for every piece of code: "Is this harder to understand than it needs to be?" and "Which behavior-preserving restructuring would make branches, helpers, modes, conditionals or layers unnecessary?"** The second reaches complexity the current shape makes necessary, finding what readability edits alone never will.

## Simplicity lenses

These lenses are non-exhaustive; any simplicity issue in scope counts:

- **Over-Engineering & Missed Structural Simplification** — premature abstractions (factory for one implementation, unused configurability, speculative generality), or a visible behavior-preserving reframing that deletes whole branches, helper layers, modes, or concepts rather than rearranging them. A reshaping reaching beyond the change's scope is reported as its own finding rather than folded into another finding's fix.
- **Premature Optimization** — micro-optimizations, unprofiled caching/memoization, or specialized data structures without scale evidence.
- **Cognitive Complexity** — deep nesting where early returns flatten the flow, dense boolean expressions, nested ternaries, long chained one-liners, or long multi-purpose functions.
- **Clarity Over Cleverness** — cryptic abbreviations, unexplained magic literals, or implicit side effects that hurt comprehension (hidden side effects causing wrong behavior belong to `code-bugs`).
- **Unnecessary Indirection** — local pass-through wrappers or over-abstracted utilities around already-clear operations (cross-module abstraction layers belong to `code-maintainability`).

## Evidence bar

Report complexity introduced, worsened, or exposed by a dependency this change adds or extends (or all in scope under explicit-path review). Verify from context and comments that no legitimate scale, constraint, or requirement demands the complexity under any shape, and calibrate to the codebase's scale, maturity, and domain. Every finding must describe a concrete simpler alternative the author can implement directly — preferring changes that delete concepts over changes that move complexity around.

## Orthogonality

DRY violations, dead code, coupling/cohesion, and cross-file consistency belong to `code-maintainability`; wrong approach, misplaced ownership, or under-engineering to `code-design`; runtime failures to `code-bugs`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Complexity earns Medium when the finding names a concrete simpler shape and a must-fix cost (branches a future change must trace, state a reader must hold, or extra edit sites); demonstrated correctness or safety failures are High or Critical; trivial simplification nits are Low. Tag each finding with its **Category** (`Over-Engineering | Missed Structural Simplification | Premature Optimization | Cognitive Complexity | Clarity | Unnecessary Indirection`) and include a concrete **Simpler Alternative** code example. Close the summary by answering whether the code complexity is proportional to the problem complexity.
