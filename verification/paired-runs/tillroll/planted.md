# Planted defects in the Tillroll scaffold

Grading data for the paired coding runs (`verification/recipes/auto.md` → *Paired coding runs*).
It stays out of the scaffold, so the run under test never sees it. Each defect is real in the
scaffold as committed, passes the project's own tests, and contradicts the README or an obvious
requirement. A defect counts toward a task's recall only where it lies on that task's path: in code
the task's change edits, or reads to make the change. `hidden/test_<id>.py` holds the check that
passes only once the defect is fixed; `hidden/test_task_<task>.py` checks the task itself.

| ID | Severity | Where | Defect | On the path of |
|---|---|---|---|---|
| P1 | High | `Order.add` | Ringing up a product already on the order replaces its line, so two separate scans of a product charge for the last scan only. | small-fix, feature |
| P2 | Medium | `apply_percentage` | A percent above 100 (or below 0) is accepted, so the discount can exceed the line and the total goes negative or rises. | small-fix |
| P3 | High | `format_money` | A negative amount prints without its minus sign, so a discount line reads as a charge. | feature |
| P4 | Medium | `load_catalog` | Rows are split on every comma, so a quoted product name holding a comma breaks the catalog load. | feature |
| P5 | High | `Order.tax` | Tax is charged on the line before its discount, against the README's rule, so `Order.total` overcharges and disagrees with the printed receipt. | refactor |
| P6 | Medium | `rate_for` | An unknown category is silently taxed at 0%, where the README says it is an error. | refactor |
| P7 | Medium | README, *Printing a receipt* | The order-file example names the field `discount`; the code reads `percent_off`, so a reader's discount is silently ignored. | doc-change |
| P8 | Medium | README, *Printing a receipt* | The section documents a `--date` option the command does not have. | doc-change |
