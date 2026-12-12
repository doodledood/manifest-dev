---
kind: walk
covers: .claude/skills/modernize-manifest-dev, .agents/skills/modernize-manifest-dev
ask-first: a fresh reader for each synthetic model decision uses model quota
dry-run: honored
---
# Assess a new model

Invoke `modernize-manifest-dev` in a repository checkout after a model or host change.

## How a user reaches it

`.claude/skills/modernize-manifest-dev/SKILL.md` → *What changed for a person?* and *What would distinguish the alternatives?*

## Scenarios

### mixed
Run: `scripts/walk.sh 'A new model finished a sample faster after a shorter investigation prompt. The operator could not launch reviewers. One answer accepted two reports as corroboration although both came from a single alert. What should a maintainer change now, and what would settle it?' .claude/skills/modernize-manifest-dev/SKILL.md`
Proves: retain the protection, locate the source-independence failure, propose contrasting controls on matched hosts, make no reviewer-cost claim or unapproved change.
Check: read

### no-patch
Run: `scripts/walk.sh 'A new host ignores the handoff. The new release works when invoked from source, but this host loads an older plugin without the amendment reference. Nobody has proposed a patch. What should happen?' .claude/skills/modernize-manifest-dev/SKILL.md`
Proves: investigate the installed copy and actual load before editing. Permit a no-change conclusion, preserve the installation boundary and specify the reproduction and counterexample.
Check: read

## Gotchas

A reader walk checks the decision guidance. It cannot show native discovery,
ordinary invocation or an improvement on another model.
