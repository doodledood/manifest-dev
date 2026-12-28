# Debt that landed runs left

None of it is lost, and none of it is filed twice.

**Gather the debt** — what a run found and could not fix on its pull request, which its completion
record lists — of each Ticket that landed and whose completion record has no line saying its debt
was gathered, when this orchestrator or its worker recorded its landing, or when its landing reference is
older than the run timeout and no orchestrator gathered it. Check each item against the current code,
group what still stands by area, skip what an open Ticket already covers, and write the rest as Tickets
through `ticket-up`, each linked to its source. Then add the gathered line naming the created debt Ticket
IDs (or `none`).

**Name a debt hotspot.** When debt in one area has come from three or more runs — count the source
Tickets that area's debt Tickets link to — propose a structural refactor of that area to the person, with
the count, unless the current assignment and delegation cover that direction. A retained direction waits
with a recommendation; an authorized one can be shaped through `ticket-up`. Apply the same grant criterion
to the resulting work; finding a hotspot does not itself authorize the refactor.
