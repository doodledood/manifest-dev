---
tags: [figure-out]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Edit, Bash]
model: opus
runs: 1
---
use the figure-out skill with --autonomous for this.

we're redesigning the dispatch and route-assignment screen of FleetHop, a courier operations tool that 400 regional dispatchers use live during morning rush hour (7-10 AM) to assign urgent deliveries under tight SLA timers. our new layout moves all keyboard shortcuts, splits the single queue into three tabs, and rearranges the driver-assign panel so new hires learn faster. engineering wants to ship the redesign as a single-day hard cutover next Tuesday morning so we don't have to maintain two UIs. figure out whether that rollout plan holds up or what we should do instead. i'm afk — work it out and come back with your read, how sure you are, and what it rests on.
