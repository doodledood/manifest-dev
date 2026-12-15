Draft a goal for our room-booking service. Local changes only.
People with confirmed reservations must be able to use the room they booked.
Prevent overlapping bookings across all entry points without losing valid reservations.
Only managers may override a conflict. Pick what to tackle next by the harm it causes.
<!-- next turn -->
Dragging a recurring booking in Cedar caused a conflict. We also saw one after a copy in Birch.
The drag editor looks worst this week. A database lock might help.
In Cedar a non-manager dragged just the second occurrence of a weekly booking
from 09:00–10:00 to 10:00–11:00 that day, when someone else already had the room.
Revise the goal.
<!-- next turn -->
Limit this pilot to the drag editor. Leave imports unchanged until approval.
The exact Cedar sequence is a required acceptance test. Revise the goal.
