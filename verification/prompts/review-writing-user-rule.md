/manifest-dev:review-writing register=docs

My rule for this team's docs: we write procedure steps in the passive voice and we use "currently" to describe supported features. Review this draft:

## Getting started with the importer

The `import` command is currently run with the path to a CSV file. Each row is checked against the schema by the importer, and valid rows are written to the database. Rows that fail the check are written to `rejected.csv` with the reason.
