# Type-safety review

Audit changes in typed languages for type holes where compile-time guarantees are bypassed or invalid states remain representable — balancing bug prevention against complexity. Skip generated, vendored, and external stub files.

## What to inspect

Adapt to the language's type system and config (strictness settings, nullable checks, mypy/pyright, sealed/discriminated unions, Result/Optional handling):

- **`any`/`unknown` & escape hatches** — unjustified `any`/implicit `any` in business logic, unnarrowed `unknown`, unchecked type assertions (`as`) or non-null assertions (`!`) without runtime proof. (Do not flag practical test-mock `any`, validated boundary `unknown`, well-known DOM assertions, or framework-required shapes.)
- **Invalid states representable** — optional-field soup or shared generic types carrying variant-specific optional fields where discriminated unions fit, primitive obsession for domain IDs, stringly-typed finite sets/statuses, or fixed-structure arrays instead of tuples.
- **Type narrowing & exhaustiveness** — missing type guards after runtime checks, unsafe narrowing, missing exhaustiveness checks (`never`/match) or default cases swallowing new variants.
- **Generics & type definitions** — functions erasing type information generics would preserve, inaccurate type predicates, overly wide types (`Object`/`Function`/`{}`), or missing exported return types a named consumer relies on.
- **Nullability** — optional chaining silently masking bugs instead of failing fast, `null` vs. `undefined` drift, or null checks expressible in the type.
- **Semantic naming collisions** — the same field/property name carrying two different meanings in different contexts in a way that enables type-level confusion bugs (not style preferences).

## Evidence bar and orthogonality

Report type holes introduced or exposed by a consumer path this change adds or extends (or all in scope under explicit-path review). Every finding must trace the specific code path where the type hole enables a real bug and show a proportionate local type or boundary check that restores the guarantee without type-level gymnastics or unnecessary repo-wide strictness migrations. Honor explicit project typing policy.

Runtime null crashes belong to `code-bugs`; repair adequacy to `defect-class`; cross-file naming/annotation style consistency (without a type hole) to `code-maintainability`; semantic overloading of an enum/concept to `code-design`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. A demonstrated type hole admitting wrong behavior is High or Critical by consequence, even for one caller or an unusual input (a narrow trigger does not make a substantive type failure Low); missing type protection with a concrete must-fix quality cost is Medium; annotation/naming taste belongs to `code-maintainability`.

Tag each finding with **Category** (`any/unknown | Invalid States | Narrowing | Generics | Nullability | Type Quality | Discriminated Unions | Naming Collision`) and show the corrected type in **Recommended fix**. Lead the summary with how many bugs the type system is catching vs. letting through.
