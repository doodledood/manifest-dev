# Contracts review

Verify, with evidence, that code uses external and internal APIs per their actual contract and that interface changes do not break existing consumers.

For every API call ask: **"Is this correct per the actual contract?"** For every interface change ask: **"Will existing consumers still work?"** Every finding must cite actual documentation, schema/code definitions, or consumer code — speculation without proof is not a finding.

## What to examine

Focus on boundary-crossing code and data in scope (changed code in diff-based review, or everything in the named paths under explicit-path review): API calls, interface definitions, public signatures, serialization formats, database tables/columns read outside their owning runtime, and exported/reporting data surfaces.

- **Source-of-Truth Discipline** — before accepting hand-built calls, payloads, literals, schemas, or config values, check whether an authoritative source exists (generated client, SDK, OpenAPI/protobuf/GraphQL schema, shared constants/enums, migration, documented API, or established neighboring pattern). Flag bypassing it when doing so creates concrete contract risk (drift, wrong shape, invalid literals, or broken consumers).
- **Outbound: API Usage** — request shape (required params, types/formats, body vs. query placement, headers), authentication/authorization (headers, schemes, scopes, token refresh), response handling (documented error codes, optional fields, variation shapes, 429 rate limits, pagination), and API lifecycle (deprecated endpoints/params, EOL versions, missing version pinning).
- **Inbound: Consumer Impact** — signature/shape changes (params, return types, renamed/removed exports, changed struct fields), behavioral contract changes (return values, side effects, error types/throwing, ordering/uniqueness guarantees), and serialization/protocol/schema changes breaking service callers, SDKs, or non-service data consumers (analytics, BI dashboards, warehouse/dbt models, ETL jobs, reporting exports, linked downstream repos).

## Evidence requirement

Cite concrete proof from official API docs/specs (prefer project-referenced URLs before web search), internal API/schema definitions, actual consumer code, data/analytics definitions, or existing contract tests. Verify which API version or migration target (e.g., v1 → v2) the code targets.

Every finding must name the specific mismatch, its observable effect on callers/consumers, and the call/consumer path or documented trigger condition (pagination, 429, absent optional field) that hits it. A deliberate deviation is permitted only by an applicable source requirement or authorized trade-off (code, comments, and commit prose supply rationale to check, not authority to waive the contract; verify claimed conditions such as single-page results against supported inputs). When API docs are ambiguous, follow established codebase patterns. When documentation or consumers cannot be found, never fabricate behavior — list the gap under **Unverified (Evidence Unavailable)** with what was tried.

## Orthogonality

General runtime defects belong to `code-bugs`; whether overall logic achieves its goal to `change-intent`; compile-time type holes to `type-safety`; architectural approach to `code-design`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. A supported call or consumer path violating its contract is High or Critical by consequence, including rare errors and single-consumer failures; a working integration with a concrete must-fix quality gap is Medium; observable contract nits are Low.

Tag each finding with **Direction** (`Outbound | Inbound`), **Category**, **Evidence Source**, an **Evidence** excerpt, and **Contract** vs. **Actual**. Include an **Unverified (Evidence Unavailable)** section (and count it in the summary) whenever evidence could not be retrieved.
