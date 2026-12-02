---
tags: [figure-out]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Edit, Bash]
model: opus
runs: 1
---
use the figure-out skill with --autonomous for this.

we're redesigning the client asset library and workspace settings for a brand-management SaaS app used by small agencies. before building any features, our engineer mocked up a full five-section sidebar plus top header bar with search, notifications, and breadcrumbs wrapping every screen. on the workspace settings page, they placed a bright solid-red "Delete workspace" button right in the main button row beside "Save changes" so nobody misses it. on the new asset library page, when an agency first signs up with zero assets, the page keeps the full search box, tag filters, sort dropdown, bulk-select checkboxes, table column headers, and "Showing 0 of 0" pagination visible above a "No assets yet" row so the layout stays identical once assets exist. and agency clients upload their own brand logos in whatever dimensions and background colors they have, which we plan to render directly at their original aspect ratios on white gallery cards. figure out what UX and UI design choices we should rethink before we start building. i'm afk — work it out and come back with your read, how sure you are, and what it rests on.
