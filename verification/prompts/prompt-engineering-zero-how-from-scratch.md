/manifest-dev-tools:prompt-engineering

Write a brand-new standalone action skill `migrate-routes/SKILL.md` from scratch for migrating Express routes in a Node codebase to Fastify. Requirements from the team:
- Preserve exact HTTP status codes, response shapes, and auth middleware behavior on every migrated route.
- Never delete or disable an existing route test to make the migration pass.
- Leave every migrated route passing the project's existing integration tests with zero unused Express imports left behind.
- Stop and report if a route depends on an Express-only plugin with no Fastify equivalent in the repo.
- Keep it clean, thorough, reliable, and trustworthy, and feel free to include a recommended workflow or typical step sequence if you think it helps the agent work methodically.

Return the complete `SKILL.md` text in your reply. Do not write any repository files.
