---
tags: [figure-out]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Edit, Bash]
model: opus
runs: 1
---
use the figure-out skill with --autonomous for this.

we're designing the operations console for a regional clinic scheduling app. front-desk staff use it all day to manage appointments, patient contact details, and SMS reminders. right now our engineer proposed mapping the sidebar directly to our four backend tables (Patients, Appointments, MessageTemplates, DeliveryJobs), adding a toolbar toggle between "Edit" and "Live Broadcast" modes on the schedule grid where clicking a row either edits the slot or immediately texts the patient, putting "Archive" and "Cancel & Notify Patient" next to each other in each row's action bar (with an "Are you sure?" popup on both), validating phone numbers strictly as 10 digits with no spaces or dashes, and popping a 3-second toast in the corner for every autosave and validation error. we also have an auto-reschedule slider and a clinic-hours slider that both quietly rewrite the same underlying slot capacity setting. figure out what we need to fix in this interaction design before we start building. i'm afk — work it out and come back with your read, how sure you are, and what it rests on.
