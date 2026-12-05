---
tags: [figure-out]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Edit, Bash]
model: opus
runs: 1
---
use the figure-out skill with --autonomous for this.

we run a dog-walking marketplace app. next we're building the three screens an owner sees after booking: the booking confirmation, the live walk screen (map and timer while the walker is out), and the walk report that arrives afterwards (photos, distance, the walker's notes). our landing page says "know your dog is happy on every walk" and "book a walker you trust in two taps". the plan is to build all three from our design system's data-table and stat-card components so they match the rest of the app, which is mostly account settings and billing; the walk report would reuse the invoice-line layout, since it's basically a receipt for the walk. we also want more owners on our monthly Walk Plan but haven't decided where that goes. figure out what we should get right in these screens before we build. i'm afk — work it out and come back with your read, how sure you are, and what it rests on.
