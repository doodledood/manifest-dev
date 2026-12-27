/manifest-dev-tools:review-prompt

Review these two draft skills and report findings without editing any files:

### Skill A — Pure-data knowledge skill (`internal-ids/SKILL.md`)
```markdown
---
name: internal-ids
description: 'Reference for internal entity ID prefixes and parsing rules when writing schemas, queries, or fixtures.'
user-invocable: true
---

Internal IDs use fixed prefixes followed by 16 lowercase Crockford base32 characters:

- `usr_` — User account (global, immutable)
- `org_` — Organization workspace
- `inv_` — Invoice (`inv_01hzx4k8m2n9p7q3`)
- `pay_` — Payment attempt (never reuse an `inv_` ID as a payment ID)

Never accept unprefixed IDs at API boundaries; validate prefix and length before querying. Date-stamped facts as of 2026-12.
```

### Skill B — Safety-critical failover skill (`pg-failover/SKILL.md`)
```markdown
---
name: pg-failover
description: 'Promote the standby PostgreSQL replica to primary during an outage without split-brain.'
user-invocable: true
---

Promote the standby replica to primary with zero split-brain writes.

## Required safety sequence (hard invariant)

1. Fence writes on the old primary (revoke write routing and confirm zero active write connections in `pg_stat_activity`). Do not advance until write connections read `0` or the old host is confirmed power-fenced.
2. Confirm the target standby has replayed through the final archived WAL LSN, then promote it.
3. Verify read/write health on the new primary and report the promoted host and LSN.

If fencing cannot be verified, stop immediately without promoting and report the blocking state.
```
