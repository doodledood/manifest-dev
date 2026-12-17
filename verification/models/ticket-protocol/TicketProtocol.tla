--------------------------- MODULE TicketProtocol ---------------------------
(* A model of manifest-dev's Ticket protocol, for one Ticket.

   The shipped prose is the code this models. Each action and property below carries the
   sentences it encodes as `Quote <file>: "<sentence>"` comments, paths relative to
   claude-plugins/manifest-dev/skills/; tests/test_ticket_protocol_model.py fails when a quoted
   sentence leaves its file. An action that models the world rather than the protocol carries a
   `World:` comment instead, and a branch that restores an old, wrong behavior is marked `Pre-fix:`.

   Scope: one Ticket; the orchestrators in Orchs and standalone unattended `--run` runners in Solos,
   sharing one automation identity, each able to launch/bootstrap, take over (Orchs), and land;
   one run per launch; a person who can push to the pull request's
   branch, claim, pick, close or reopen the Ticket, close or approve the pull request, apply the
   escalation mark, answer an escalation, withdraw the Auto grant, and add or remove a `Paused:`
   line; a hand run the person who picked the Ticket starts, writing as the automation identity,
   never told to land; an interrupted orchestrator that can reconnect to a surviving worker,
   or that stops because every pause left waits on the person, with a later orchestrator that may
   start after it; a picker or tidying session that reads the store once;
   a base branch that moves at most once (or twice when `"base2"` is in Env); each world event at
   most once. Liveness holds within that bound. Orchestrator three-failed-launches escalation is
   outside it (one crash at most); a standalone decision before the fourth in-place repair is
   checked with `"base2"` in Env.

   Grant provenance: Grant says who set the venue's grant state, and only a person with authority
   to grant, or the automation identity while a grant decision records a grant, makes it count.

   Effort pauses model a service outage and loss of access requiring a person. "inherited"
   starts the Ticket with a red check on the base. Its own worker repairs it before readiness.

   An orchestrator's read sorts the Ticket as orchestrate/SKILL.md's sort does, into the first
   category whose conditions hold: LeftAlone, ToLand, Running, ToRecover, Ready.

   A deferred Ticket's signpost is world state: its condition reads as met, unmet or unreadable at
   the source it names, as Signpost says at the start, and the world may make it read as met once.

   PreFix names the old behaviors to restore, each a protocol rule as it stood before a fix:
   "stall", the landing check stops with nothing relaunched or escalated when the head, a check
   or a protection fails; "record", a launcher decides from its earlier read whether to create the
   attempt record; "escalated", the lander does not look for the escalation mark; "deferred", a
   launcher does not read a deferred Ticket's signpost; "stranded", a ready mark another
   orchestrator's run left fits no category, so nobody adopts it; "grant", the grant state counts
   whoever set it; "pick", a picker writes its claim as the automation identity; "handrun", a hand
   run stands down on any person's claim, its starter's included; "repair", the repair Ticket runs
   under a person's pause too; "percause", an effort carries one orchestrator's pause, so a
   second cause's pause is never recorded; "handclose", a person's merge is recorded only at an
   orchestrator's landing turn, which a person's claim keeps it from, and no picker records it;
   "checkins", an orchestrator keeps checking in on a pause only the person can clear;
   "standalone", a standalone unattended `--run` run creates its initial attempt record without
   re-reading after writing; "sland_cap", a standalone landing run repairs in place without
   capping at three; "park", a worker stops on an inherited failure; "exit", a worker exits
   while awaiting a review; "noassign_assign", a launcher or standalone bootstrap still writes an
   automation venue claim in `attempt-record-only` mode; and "noassign_standdown", row *Stand down*
   exempts the session's account on unattended runs in `attempt-record-only` mode so a shared-account
   human pause fails to stop work. Each prefix configuration restores one, and the
   `prefix` scenario of verification/recipes/ticket-protocol-model.md expects TLC to report the
   violation each causes. *)
EXTENDS Integers, Sequences

CONSTANTS Orchs,     \* the orchestrators sharing the automation identity
          Solos,     \* standalone unattended `--run` runners sharing the automation identity
          Env,       \* the world events this configuration allows, each at most once
          PreFix,    \* the set of old behaviors restored, named above; {} for the protocol as it stands
          MaxRuns,   \* launches per orchestrator, a bound for TLC; no run reaches it
          Signpost,  \* "none" (not deferred), or how its condition reads at the start: "met", "unmet" or "unreadable"
          Hand,      \* the hand run's runner, a model value
          Grant,     \* who set the grant state at the start: "none", "person" (with authority to grant), "decided" (the automation identity, a grant decided), "bare" (the automation identity, none decided) or "other"
          Writer     \* the Ticket's author has write access to the repository

None == <<"", 0>>                       \* no run
Live == {"start", "work", "prepush", "push", "prewrite"}
Old(b) == b \in PreFix
VARIABLES
  recs,        \* the attempt-record comments on the Ticket, in the order the venue created them
  claim,       \* "none", "auto" (the automation identity) or "person"
  closed,      \* the Ticket is closed
  autoClosed,  \* automation closed it
  landedNow,   \* a landing was observed since the Ticket was last opened
  mark,        \* the escalation mark
  prOpen, merged, red, review, \* the pull request: open, merged, a required check red, a review still owed
  branch,      \* head commit of the Ticket's stable branch, which is the pull request's head
  base,        \* the target branch's commit
  nextC,       \* the next fresh commit
  used,        \* the world events already spent
  opc,         \* each orchestrator's step; "gone" once it has stopped
  saw,         \* whether it saw an attempt record at its last read (and, after OClaim, whether OClaim edited an existing record in place)
  lview,       \* the head it read from the record before merging
  n,           \* how many runs it has launched
  rpc, rbase, rlocal, rmerged, \* its current run: step, head it built on, commit it made, base it merged
  bad,         \* set when automation merges a Ticket that carries the escalation mark
  label,       \* who set the grant state now: "none", "person", "decided", "bare" or "other"
  picked,      \* a person picked the Ticket
  ppause,      \* a person's `Paused:` line stands on the effort
  opause,      \* the causes an orchestrator's pause stands for
  failing,     \* the causes outside the Ticket that fail now
  noted,       \* the causes an orchestrator has written a pause for
  spc,         \* each standalone unattended run's step
  sview,       \* the head a standalone landing run read from the record before merging
  srep         \* how many in-place landing repairs a standalone landing run has done

svars == <<spc, sview, srep>>
evars == <<label, picked, ppause, opause, failing, noted, svars>>
vars == <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
          branch, base, nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* The orchestrators' runs, the hand run, and standalone unattended runs.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A **hand run**, one a person starts by invoking `run-ticket` with a bare reference, writes as whatever account its session writes as"
\* Quote run-ticket/SKILL.md: "`--run <run-id>` means this run was started unattended"
Runners == Orchs \cup {Hand} \cup Solos

Rec(r, rdy, h, b, t, end) == [run |-> r, ready |-> rdy, head |-> h, base |-> b, timedOut |-> t, ended |-> end]
HasRec == Len(recs) > 0
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Where two comments on a Ticket carry the same marker, the comment the venue created first decides"
TheRec == recs[1]
RunOf(r) == <<r, n[r]>>
LiveRun(r) == rpc[r] \in Live \/ (rpc[r] = "ready" /\ ~closed /\ ~merged /\ prOpen)
Named(r) == HasRec /\ TheRec.run = RunOf(r)
NamedLive == \E r \in Runners : Named(r) /\ LiveRun(r)
Owner(o) == HasRec /\ TheRec.run[1] = o
Reopened == merged /\ ~landedNow     \* reopened after its pull request merged
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The ready mark and the drafted answer name the run that wrote them, and count only while the run facts name that run"
ReadyValid == HasRec /\ TheRec.ready # None /\ TheRec.ready = TheRec.run
NoAssign == "noassign" \in Env
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Under `Automation claims: attempt-record-only`: **held by a person** whenever any venue claim or assignee stands (including a shared account); with no venue claim, **held by automation** when the deciding trusted attempt record carries an active or unfinished attempt for its current run ID"
HeldByAuto == IF NoAssign THEN (IF HasRec THEN claim = "none" /\ ~TheRec.ended /\ ~(ReadyValid /\ Reopened) ELSE FALSE) ELSE claim = "auto"
Unclaimed == IF NoAssign THEN (claim = "none" /\ (IF HasRec THEN TheRec.ended \/ (ReadyValid /\ Reopened) ELSE TRUE)) ELSE claim = "none"
\* How the signpost's condition reads at its source now.
CondReads == IF "cond" \in used THEN "met" ELSE Signpost
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "It counts when a person with authority to grant set it, or when the automation identity set it while the deciding grant decision records a grant"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A grant state anyone else set, or one the automation identity set with no grant decided, grants nothing, and the Ticket reads as ungranted."
Granted == label \in {"person", "decided"}
\* Pre-fix: the grant state counts whoever set it.
Counts == IF Old("grant") THEN label # "none" ELSE Granted
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "**paused by an orchestrator** while any orchestrator's pause stands, one per cause"
Paused == ppause \/ opause # {}
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Nothing starts in it — no launch, no landing turn."
\* Pre-fix: the repair bypass also overrode the person's line.
Held == Paused /\ ~Old("repair")
\* Access can only be restored by a person. An open attempt keeps its owner present.
WaitsOnPerson == opause = {"access"} /\ opause \subseteq failing /\ ~HasRec
\* The orchestrator a configuration with "ostart" starts later.
Late == CHOOSE o \in Orchs : TRUE

Init ==
  /\ label = Grant /\ picked = FALSE /\ ppause = FALSE /\ opause = {}
  /\ failing = (IF "access" \in Env THEN {"access"} ELSE {}) /\ noted = {}
  /\ recs = << >> /\ claim = "none" /\ closed = FALSE /\ autoClosed = FALSE /\ landedNow = FALSE
  /\ mark = FALSE /\ prOpen = TRUE /\ merged = FALSE /\ red = ("inherited" \in Env) /\ review = FALSE
  /\ branch = 0 /\ base = 0 /\ nextC = 1 /\ used = {}
  /\ opc = [o \in Orchs |-> IF "ostart" \in Env /\ o = Late THEN "idle" ELSE "read"] /\ saw = [o \in Orchs |-> FALSE] /\ lview = [o \in Orchs |-> 0]
  /\ n = [r \in Runners |-> 0]
  /\ rpc = [r \in Runners |-> "none"] /\ rbase = [r \in Runners |-> 0] /\ rlocal = [r \in Runners |-> 0]
  /\ rmerged = [r \in Runners |-> 0] /\ bad = FALSE
  /\ spc = [s \in Solos |-> "init"] /\ sview = [s \in Solos |-> 0] /\ srep = [s \in Solos |-> 0]

---------------------------------------------------------------------------------------------
(* Orchestrator o *)

\* The sort, category by category, in its order.
\* Quote orchestrate/SKILL.md: "Each Ticket takes the first category below whose conditions hold, so it is in exactly one."
\* Quote orchestrate/SKILL.md: "A run that is not yours belongs to another orchestrator until row *Take over* lets you take its Ticket; leave it alone until then"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "whose timeout has passed and whose session is no longer live"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "when it is deferred, its `Revisit when` condition read as met at the source it names"
\* Quote orchestrate/SKILL.md: "*Left alone*, each with its reason: held by a person; escalated"
LeftAlone(o) ==
  \/ closed \/ mark \/ claim = "person"
  \/ HasRec /\ ~Owner(o) /\ (~TheRec.timedOut \/ NamedLive)
  \* Pre-fix: the launcher does not read the signpost.
  \/ ~Old("deferred") /\ Signpost # "none" /\ CondReads # "met"
  \* Quote orchestrate/SKILL.md: "ungranted, its author without write access"
  \/ ~Counts /\ ~Writer

\* Quote orchestrate/SKILL.md: "*Running*: its run facts name a live run."
Running == NamedLive /\ ~ReadyValid

\* Quote orchestrate/SKILL.md: "*To land*: ready to land and not reopened after its merge, under a run of yours or one you adopt before its landing turn (row *Adopt a ready mark*)."
\* Pre-fix: a ready mark another orchestrator's run left fits no category.
ToLand(o) == ReadyValid /\ ~Reopened /\ (Owner(o) \/ ~Old("stranded"))

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "**To recover**: held by automation, no live run, and either the last run failed before readiness"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "marked ready a pull request that merged before the Ticket was reopened"
ToRecover == HeldByAuto /\ (~HasRec \/ ~ReadyValid \/ Reopened)

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "**Ready**: open, unclaimed, every Ticket it depends on closed"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "**Dispatchable**: ready, not escalated"
\* Quote orchestrate/SKILL.md: "*Ready*: dispatchable, and matching any type filter."
Ready == Unclaimed

\* Quote orchestrate/SKILL.md: "Read every Ticket in scope whole"
\* Quote orchestrate/SKILL.md: "from then on it sorts as below like one of yours (*Taking over*)"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "so no other orchestrator adopts the mark while its holder checks in"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "and the effort not paused |"
\* Pre-fix: an orchestrator goes on giving turns while every pause left waits on the person.
ORead(o) ==
  /\ opc[o] = "read" /\ ~LeftAlone(o) /\ ~Running /\ ~Held /\ (~WaitsOnPerson \/ Old("checkins"))
  /\ \/ ToLand(o) /\ Owner(o) /\ opc' = [opc EXCEPT ![o] = "land"] /\ UNCHANGED saw
     \/ ToLand(o) /\ ~Owner(o) /\ n[o] < MaxRuns /\ opc' = [opc EXCEPT ![o] = "adopt"] /\ UNCHANGED saw
     \/ ~ToLand(o) /\ (ToRecover \/ Ready) /\ n[o] < MaxRuns
        /\ opc' = [opc EXCEPT ![o] = "claim"] /\ saw' = [saw EXCEPT ![o] = HasRec]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Adopting a ready mark: the run facts and the mark take a run ID of o's own, with a fresh start
\* time, the head and base kept, and no run started; the next read is the re-read after writing.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "| **Adopt a ready mark** | Ready to land, the timeout of the run that wrote the mark passed, and no live run | An orchestrator |"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "keeps the head and base commits the mark names, the launch count and whether the last launch repaired a landing, and starts no run"
\* Quote orchestrate/SKILL.md: "Re-read the Ticket after an adoption"
OAdopt(o) ==
  /\ opc[o] = "adopt"
  /\ LET r == <<o, n[o] + 1>> IN
     /\ n' = [n EXCEPT ![o] = @ + 1]
     /\ recs' = [recs EXCEPT ![1] = [@ EXCEPT !.run = r, !.ready = r, !.timedOut = FALSE]]
  /\ opc' = [opc EXCEPT ![o] = "read"]
  /\ UNCHANGED <<claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch, base,
                 nextC, used, saw, lview, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote orchestrate/SKILL.md: "Write the launch facts (and claim it only in default `venue` claim mode)"
\* Quote orchestrate/SKILL.md: "Create the attempt record when the Ticket has none."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The run facts name a run of its own with a fresh start time, so its timeout runs from the takeover"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A comment edit replaces the whole comment, so the last writer wins"
\* Pre-fix: under `noassign_assign`, a launcher still writes an automation venue claim in `attempt-record-only` mode.
OClaim(o) ==
  /\ opc[o] = "claim"
  /\ LET r == <<o, n[o] + 1>> IN
     \* An assignee a person set stays: in `venue` mode the automation identity is added beside it;
     \* in `attempt-record-only` mode venue claims stay untouched.
     /\ claim' = IF NoAssign /\ ~Old("noassign_assign") THEN claim
                 ELSE (IF claim = "person" THEN "person" ELSE "auto")
     /\ n' = [n EXCEPT ![o] = @ + 1]
     \* Pre-fix and fixed alike, the launcher acts on what it read: a record it saw is edited in
     \* place, and with none seen it creates one. The fix adds the re-read in OVerify.
     /\ recs' = IF saw[o] /\ HasRec
                THEN [recs EXCEPT ![1] = [@ EXCEPT !.run = r, !.timedOut = FALSE, !.ended = FALSE]]
                ELSE Append(recs, Rec(r, None, 0, 0, FALSE, FALSE))
     /\ saw' = [saw EXCEPT ![o] = (saw[o] /\ HasRec)]
  \* Pre-fix: no re-read after writing; the launcher starts its run at once.
  /\ opc' = [opc EXCEPT ![o] = IF Old("record") THEN "launch" ELSE "verify"]
  /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch, base,
                 nextC, used, lview, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote orchestrate/SKILL.md: "Re-read the Ticket after writing"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A writer whose comment is not the first removes its own and stands down"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "An orchestrator or an external launcher, re-reading the Ticket before it writes and after"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "removing only a non-first or brand-new first comment you just created (never an existing record)"
OVerify(o) ==
  /\ opc[o] = "verify"
  /\ IF Named(o) /\ ~closed /\ ~mark /\ HeldByAuto /\ ~Held
     THEN /\ opc' = [opc EXCEPT ![o] = "launch"] /\ UNCHANGED <<recs, claim>>
     ELSE /\ recs' = IF saw[o] /\ Named(o) THEN recs
                     ELSE SelectSeq(recs, LAMBDA x : x.run # RunOf(o))
          /\ claim' = IF ~NoAssign /\ ~saw[o] /\ Named(o) /\ Len(recs) = 1 /\ claim = "auto"
                      THEN "none" ELSE claim
          /\ opc' = [opc EXCEPT ![o] = "read"]
  /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                 base, nextC, used, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote orchestrate/SKILL.md: "Start a new agent session"
OLaunch(o) ==
  /\ opc[o] = "launch"
  /\ rpc' = [rpc EXCEPT ![o] = "start"] /\ opc' = [opc EXCEPT ![o] = "wait"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>

\* Quote orchestrate/SKILL.md: "Check in at readiness, on a reply, whenever a run or a landing turn ends"
OWait(o) ==
  /\ opc[o] = "wait" /\ (rpc[o] = "ready" \/ ~LiveRun(o))
  /\ opc' = [opc EXCEPT ![o] = "read"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

Escalate(o) ==   \* the escalation record and mark go on first, then readiness is cleared and the claim released
  /\ mark' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
  /\ recs' = (IF HasRec THEN [recs EXCEPT ![1] = [@ EXCEPT !.ready = None, !.ended = TRUE]] ELSE recs)
  /\ opc' = [opc EXCEPT ![o] = "read"]
  /\ UNCHANGED <<saw, n>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The live run does the work."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "relaunching only if it is gone"
RepairInPlace(o) ==
  /\ IF NamedLive
     THEN /\ opc' = [opc EXCEPT ![o] = "wait"] /\ UNCHANGED saw
     ELSE /\ opc' = [opc EXCEPT ![o] = "claim"] /\ saw' = [saw EXCEPT ![o] = TRUE]
  /\ UNCHANGED <<recs, claim, mark, n>>

\* The landing turn, ticket-up/references/AUTOMATED_EXECUTION.md *Landing* steps 1 to 4.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "when the Ticket is closed; when a person holds the claim (except, on a hand run, the account the run writes as or the person who started it); or, on an unattended run or landing, when the Ticket is escalated"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A merged pull request counts as the Ticket's landing only when the Ticket was not reopened after that merge"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "When the base has moved since the base commit the record names, the run merges the base in"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "When the head has changed or a required check fails, the run repairs it in place."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A Ticket reopened after its merge is new work: the lander stops"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A required review holds the pull request on the person's list with no escalation mark."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "If delivery is impossible, use row *Close without landing* and row *Escalate*."
\* Quote orchestrate/SKILL.md: "The worker keeps the turn during active repair, including when the base moves."
OLand(o) ==
  /\ opc[o] = "land"
  \* Pre-fix: the lander does not look for the escalation mark.
  /\ IF closed \/ claim = "person" \/ (mark /\ ~Old("escalated")) \/ ~ReadyValid \/ ~Owner(o) \/ Reopened \/ (NoAssign /\ ~HeldByAuto)
     THEN opc' = [opc EXCEPT ![o] = "read"] /\ UNCHANGED <<recs, claim, mark, saw, n, closed, autoClosed, landedNow>>
     ELSE IF merged /\ landedNow   \* a person merged it since the Ticket was opened
     THEN /\ closed' = TRUE /\ autoClosed' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
          /\ opc' = [opc EXCEPT ![o] = "read"]
          /\ UNCHANGED <<mark, saw, n, landedNow>>
     ELSE IF ~prOpen
     THEN Escalate(o) /\ UNCHANGED <<closed, autoClosed, landedNow>>
     ELSE IF ~Counts   \* ungranted: it waits for a person to land it; the turn passes
     THEN opc' = [opc EXCEPT ![o] = "read"] /\ UNCHANGED <<recs, claim, mark, saw, n, closed, autoClosed, landedNow>>
     ELSE IF ~Old("stall") /\ TheRec.base # base
     THEN RepairInPlace(o) /\ UNCHANGED <<closed, autoClosed, landedNow>>
     ELSE IF Old("stall") /\ (TheRec.base # base \/ branch # TheRec.head \/ red \/ review \/ ~prOpen)
     \* Pre-fix: the protections refuse a branch behind the base, and the lander "reports the
     \* current state and stops" for that and every other failure; nothing is relaunched.
     THEN opc' = [opc EXCEPT ![o] = "read"] /\ UNCHANGED <<recs, claim, mark, saw, n, closed, autoClosed, landedNow>>
     ELSE IF branch # TheRec.head \/ red
     THEN RepairInPlace(o) /\ UNCHANGED <<closed, autoClosed, landedNow>>
     ELSE IF review      \* held for the person's approval; the turn passes
     THEN opc' = [opc EXCEPT ![o] = "read"] /\ UNCHANGED <<recs, claim, mark, saw, n, closed, autoClosed, landedNow>>
     ELSE /\ opc' = [opc EXCEPT ![o] = "merge"]
          /\ UNCHANGED <<recs, claim, mark, saw, n, closed, autoClosed, landedNow>>
  /\ lview' = [lview EXCEPT ![o] = IF HasRec THEN TheRec.head ELSE 0]
  /\ rpc' = IF opc'[o] = "wait" THEN [rpc EXCEPT ![o] = "start"] ELSE rpc
  /\ UNCHANGED <<prOpen, merged, red, review, branch, base, nextC, used, rbase, rlocal, rmerged, bad, evars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Merges with the head pinned"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A Ticket closes only after its landing is observed"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "closes the Ticket, and then releases the automation claim"
\* World: the repair Ticket's merge makes its check pass on the base.
OMerge(o) ==
  /\ opc[o] = "merge"
  /\ IF branch = lview[o] /\ prOpen /\ ~merged /\ ReadyValid /\ Named(o) /\ TheRec.base = base /\ Counts /\ ~red /\ ~review
        /\ ~closed /\ claim # "person" /\ (~NoAssign \/ HeldByAuto) /\ (~mark \/ Old("escalated"))   \* Pre-fix: the mark is not looked for
     THEN /\ merged' = TRUE /\ landedNow' = TRUE /\ closed' = TRUE /\ autoClosed' = TRUE
          /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
          /\ bad' = (bad \/ mark) /\ opc' = [opc EXCEPT ![o] = "read"]
          /\ UNCHANGED failing
     ELSE /\ opc' = [opc EXCEPT ![o] = "land"] /\ UNCHANGED <<recs, merged, landedNow, closed, autoClosed, claim, bad, failing>>
  /\ UNCHANGED <<mark, prOpen, red, review, branch, base, nextC, used, saw, lview, n,
                 rpc, rbase, rlocal, rmerged, label, picked, ppause, opause, noted, svars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "An effort with two or more Tickets blocked by the same cause outside the reach of a code change"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "with no orchestrator's pause naming that cause"
\* World: the one Ticket stands for as many of the effort's Tickets as the row asks to fail on the cause.
\* Pre-fix: an effort carries one orchestrator's pause, and a second cause's pause removes itself.
OPause(o) ==
  /\ opc[o] = "read"
  /\ \E c \in failing \ opause :
       /\ opause' = IF Old("percause") /\ opause # {} THEN opause ELSE opause \cup {c}
       /\ noted' = noted \cup {c}
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, failing, svars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "That pause removed; the effort stays paused while any other stands"
\* Quote orchestrate/SKILL.md: "At start and each check-in test each cause and apply row *Lift a pause*."
OLift(o) ==
  /\ opc[o] = "read"
  /\ \E c \in opause \ failing : opause' = opause \ {c}
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, failing, noted, svars>>

\* Quote orchestrate/SKILL.md: "Keep checking while an outage may clear on its own."
\* Quote orchestrate/SKILL.md: "If only a person can resolve it, leave that cause on the list."
\* Quote orchestrate/references/AUTONOMOUS.md: "no run is live and no pause needs further check-ins"
\* Pre-fix: the orchestrator never stops for a pause only the person can clear.
OStopForPerson(o) ==
  /\ opc[o] = "read" /\ WaitsOnPerson /\ ~NamedLive /\ ~Old("checkins")
  /\ opc' = [opc EXCEPT ![o] = "gone"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* A person's merge recorded at a check-in, whoever holds the claim; the pause holds no close.
\* Quote orchestrate/SKILL.md: "When a person has merged a Ticket's pull request, record the landing reference and close the Ticket as row *Merge by a person* says, whoever holds its claim."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "On a Ticket not escalated, whichever session meets that landing first, whoever holds the claim"
\* Pre-fix: a person's claim keeps the orchestrator from recording it.
ORecordMerge(o) ==
  /\ opc[o] = "read" /\ merged /\ landedNow /\ ~closed /\ ~mark /\ (claim # "person" \/ ~Old("handclose"))
  /\ closed' = TRUE /\ autoClosed' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
  /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
  /\ UNCHANGED <<landedNow, mark, prOpen, merged, red, review, branch, base, nextC, used, opc,
                 saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

---------------------------------------------------------------------------------------------
(* The current run of runner r — an orchestrator's, the hand run, or a standalone unattended run — whose run ID is RunOf(r) *)

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "when the Ticket is closed; when a person holds the claim (except, on a hand run, the account the run writes as or the person who started it); or, on an unattended run or landing, when the Ticket is escalated"
\* Quote run-ticket/SKILL.md: "stand down where `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Stand down*, says"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "when the run ID in the record is not its own"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "| **Hand run** | Open, whatever its grant or escalation mark"
\* Pre-fix: a hand run stands down on any person's claim, its starter's included (`handrun`);
\* under `noassign_standdown`, an unattended run on a shared account ignores a person's claim.
Stops(r) == ~Named(r) \/ closed \/
            (IF r = Hand THEN Old("handrun") /\ claim = "person"
             ELSE (claim = "person" /\ ~(NoAssign /\ Old("noassign_standdown"))) \/ mark)

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "If it still owns a pull request, wait for the owner to resolve the conflict under *Waiting and acceptance*."
\* A standalone worker holds its place while its writes are suspended, even mid-repair.
WaitingForOwner(r) == r \in Solos /\ Named(r) /\ prOpen /\ ~merged /\ (mark \/ closed \/ ~HeldByAuto)

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "After a trusted continuation clears an escalation, the same live run rechecks ownership, reclaims the Ticket if unclaimed in default `venue` claim mode — or, under `attempt-record-only`, refreshes the attempt record's run facts with a fresh run ID"
\* WAnswer clears an escalation mark raised by WMark or SEscalate.
SResume(s) ==
  /\ spc[s] = "run" /\ Named(s) /\ LiveRun(s) /\ claim = "none" /\ ~mark /\ ~closed /\ prOpen /\ ~merged
  /\ IF NoAssign
     THEN /\ TheRec.ended /\ n[s] < MaxRuns
          /\ LET r == <<s, n[s] + 1>> IN
             /\ n' = [n EXCEPT ![s] = @ + 1]
             /\ recs' = [recs EXCEPT ![1] = [@ EXCEPT !.run = r, !.ready = None, !.timedOut = FALSE, !.ended = FALSE]]
             /\ rpc' = IF rpc[s] = "ready" THEN [rpc EXCEPT ![s] = "start"] ELSE rpc
             /\ UNCHANGED claim
     ELSE /\ claim' = "auto" /\ UNCHANGED <<n, recs, rpc>>
  /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                 base, nextC, used, opc, saw, lview, rbase, rlocal, rmerged, bad, evars>>

\* Quote run-ticket/SKILL.md: "There is nothing to redo only when the pull request's head is the head the record names, the base has not moved, and the recorded evidence still applies to the current criteria and actual subject, including relevant external state"
\* World: these configurations keep acceptance criteria and non-commit subject state fixed.
\* RWork abstracts successful verification and settlement of mandatory work. Evidence validity
\* under a changed criterion or receiver is outside this concurrency model; the acceptance-recovery
\* native scenario exercises that decision, not this check.
\* Quote run-ticket/SKILL.md: "A merged pull request with a completion record but an open Ticket needs the landing reference and the close, not a replacement branch; that merge is the observed landing, whoever made it"
RStart(o) ==
  /\ prOpen /\ ~landedNow /\ rpc[o] = "start" /\ ~WaitingForOwner(o)
  /\ IF Stops(o) THEN /\ rpc' = [rpc EXCEPT ![o] = "stopped"] /\ UNCHANGED <<rbase, rlocal, rmerged, closed, autoClosed, claim>>
     ELSE IF TheRec.ready # None /\ branch = TheRec.head /\ TheRec.base = base
             /\ prOpen /\ ~merged /\ ~red /\ ~review
     THEN /\ rpc' = [rpc EXCEPT ![o] = "prewrite"] /\ rlocal' = [rlocal EXCEPT ![o] = branch]
          /\ rmerged' = [rmerged EXCEPT ![o] = base] /\ UNCHANGED <<rbase, closed, autoClosed, claim>>
     ELSE /\ rpc' = [rpc EXCEPT ![o] = "work"] /\ rbase' = [rbase EXCEPT ![o] = branch]
          /\ UNCHANGED <<rlocal, rmerged, closed, autoClosed, claim>>
  /\ UNCHANGED <<recs, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, bad, evars>>

\* Quote run-ticket/SKILL.md: "Before each checkpoint, merge the target base in when it has moved"
RWork(o) ==
  /\ prOpen /\ ~landedNow /\ rpc[o] = "work"
  /\ rlocal' = [rlocal EXCEPT ![o] = nextC] /\ nextC' = nextC + 1
  /\ rmerged' = [rmerged EXCEPT ![o] = base] /\ rpc' = [rpc EXCEPT ![o] = "prepush"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, used, opc, saw, lview, n, rbase, bad, evars>>

\* Quote run-ticket/SKILL.md: "Re-read the record and the Ticket before each write and each push"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Fix every required check on this pull request, even when it fails the same way on the target base."
\* Pre-fix: the run records the inherited failure and finishes without a fix.
RPrePush(o) ==
  /\ prOpen /\ ~landedNow /\ rpc[o] = "prepush" /\ ~WaitingForOwner(o)
  /\ rpc' = [rpc EXCEPT ![o] = IF Stops(o) THEN "stopped" ELSE IF Old("park") /\ red THEN "parked" ELSE "push"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "git rejects a push that does not build on the branch's head"
\* Quote run-ticket/SKILL.md: "a rejected push from a stale run ends its writes under row *Stand down*, and the run the record names merges what is there and pushes again"
\* Quote run-ticket/SKILL.md: "Push coherent checkpoints"
RPush(o) ==
  /\ prOpen /\ ~landedNow /\ rpc[o] = "push"
  /\ IF branch = rbase[o]
     THEN /\ branch' = rlocal[o] /\ rpc' = [rpc EXCEPT ![o] = "prewrite"]
          /\ merged' = FALSE /\ red' = FALSE /\ UNCHANGED <<rbase, prOpen>>
     ELSE IF Named(o)
     THEN /\ rbase' = [rbase EXCEPT ![o] = branch] /\ rpc' = [rpc EXCEPT ![o] = "work"]
          /\ UNCHANGED <<branch, prOpen, merged, red>>
     ELSE /\ rpc' = [rpc EXCEPT ![o] = "stopped"] /\ UNCHANGED <<branch, prOpen, merged, red, rbase>>
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, review, base, nextC, used, opc,
                 saw, lview, n, rlocal, rmerged, bad, evars>>

\* A run's re-read and the write after it are adjacent calls, so the model takes them as one
\* step. The window left between them costs at most a relaunch: the lander's head check and the
\* pinned merge still hold.
\* Quote run-ticket/SKILL.md: "mark the attempt ready with this run ID, the verified head and the base it passed against"
\* Quote run-ticket/SKILL.md: "Re-read the record and the Ticket before each write and each push"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A ready mark is a checkpoint."
RWriteReady(o) ==
  /\ prOpen /\ ~landedNow /\ rpc[o] = "prewrite" /\ ~WaitingForOwner(o)
  /\ IF Stops(o)
     THEN rpc' = [rpc EXCEPT ![o] = "stopped"] /\ UNCHANGED recs
     ELSE /\ recs' = [recs EXCEPT ![1] = Rec(RunOf(o), RunOf(o), rlocal[o], rmerged[o], IF o \in Orchs THEN FALSE ELSE TheRec.timedOut, FALSE)]
          /\ rpc' = [rpc EXCEPT ![o] = "ready"]
  /\ UNCHANGED <<claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                 base, nextC, used, opc, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>

---------------------------------------------------------------------------------------------
\* Quote run-ticket/SKILL.md: "Reconcile a merge or closure before any repair, push or new ready mark."
\* Quote run-ticket/SKILL.md: "Without it, record the closure and follow *ESCALATED* for unfinished work."
\* The escalation abstracts recording the reason. A stale worker cannot change the Ticket.
RClosed(r) ==
  /\ ~prOpen /\ rpc[r] \in Live
  /\ rpc' = [rpc EXCEPT ![r] = "stopped"]
  /\ IF Stops(r) THEN UNCHANGED <<mark, claim, recs>>
     ELSE /\ mark' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = [recs EXCEPT ![1] = [@ EXCEPT !.ready = None, !.ended = TRUE]]
  /\ UNCHANGED <<closed, autoClosed, landedNow, prOpen, merged, red, review, branch,
                 base, nextC, used, opc, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>

\* Quote run-ticket/SKILL.md: "Reconcile a merge or closure before any repair, push or new ready mark."
\* A current landing interrupts work even between a successful read and the push.
RMerged(r) ==
  /\ landedNow /\ rpc[r] \in Live
  /\ IF Stops(r)
     THEN /\ rpc' = [rpc EXCEPT ![r] = "stopped"] /\ UNCHANGED <<recs, closed, autoClosed, claim>>
     ELSE /\ rpc' = [rpc EXCEPT ![r] = "done"] /\ closed' = TRUE /\ autoClosed' = TRUE
          /\ claim' = IF claim = "auto" THEN "none" ELSE claim
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
  /\ UNCHANGED <<landedNow, mark, prOpen, merged, red, review, branch,
                 base, nextC, used, opc, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>

(* The world: each event at most once, when its configuration allows it *)

Event(e) == e \in Env /\ e \notin used /\ used' = used \cup {e}

\* World: a person, GitHub's "Update branch" or a bot adds a commit to the pull request's branch.
WPush == /\ Event("push") /\ ~closed /\ prOpen /\ ~merged
         /\ branch' = nextC /\ nextC' = nextC + 1
         /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                        base, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: other work lands on the target branch, so the base moves.
WBase == /\ Event("base") /\ base' = base + 1
         /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                        branch, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: other work lands on the target branch a second time during landing repairs.
WBase2 == /\ Event("base2") /\ base' = base + 1
          /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                         branch, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a required check fails after the ready mark.
WRed == /\ Event("red") /\ ~merged /\ red' = TRUE
        /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, review, branch,
                       base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a protection starts requiring a review only a person can give.
WReview == /\ Event("review") /\ ~merged /\ review' = TRUE
           /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, branch,
                          base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: someone with write access approves the pull request.
WApprove == /\ Event("approve") /\ review /\ review' = FALSE
            /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, branch,
                           base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person applies the escalation mark to hold automation off.
WMark == /\ Event("mark") /\ ~closed /\ mark' = TRUE
         /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, prOpen, merged, red, review, branch,
                        base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person closes the pull request without merging it.
WPrClose == /\ Event("prclose") /\ prOpen /\ ~merged /\ prOpen' = FALSE
            /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, merged, red, review, branch,
                           base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person merges the pull request.
WMerge == /\ Event("pmerge") /\ prOpen /\ ~merged /\ ~closed /\ merged' = TRUE /\ landedNow' = TRUE
          /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, prOpen, red, review, branch,
                         base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person assigns themselves the Ticket.
WClaim == /\ Event("claim") /\ ~closed /\ claim' = "person"
          /\ UNCHANGED <<recs, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                         base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person closes the Ticket.
WClose == /\ Event("close") /\ ~closed /\ closed' = TRUE
          /\ UNCHANGED <<recs, claim, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                         base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a person reopens a Ticket automation closed, for example after a revert.
WReopen == /\ Event("reopen") /\ closed /\ autoClosed
           /\ closed' = FALSE /\ autoClosed' = FALSE /\ landedNow' = FALSE
           /\ UNCHANGED <<recs, claim, mark, prOpen, merged, red, review, branch,
                          base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>
\* World: a live run's session dies before it writes an outcome.
WCrash == /\ Event("crash") /\ \E r \in Runners : LiveRun(r) /\ rpc' = [rpc EXCEPT ![r] = "dead"]
          /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                         branch, base, nextC, opc, saw, lview, n, rbase, rlocal, rmerged, bad, evars>>
\* World: the recorded timeout passes in the absence of a live worker.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A host-confirmed live session takes precedence over its age."
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "That timeout stands for the holder's absence, not the run's age"
\* Quote orchestrate/SKILL.md: "Refresh each adopted mark as row *Hold a ready mark* says."
WTimeout == /\ Event("timeout") /\ HasRec /\ ~NamedLive
            /\ ({"ostop", "ostart"} \cap Env # {} => \E o \in Orchs : opc[o] = "gone")
            /\ ~(ReadyValid /\ TheRec.run[1] \in Orchs /\ opc[TheRec.run[1]] # "gone")
            /\ ~(TheRec.run[1] \in Orchs /\ opc[TheRec.run[1]] \in {"verify", "launch"})
            /\ ~(TheRec.run[1] \in Solos /\ spc[TheRec.run[1]] \in {"verify", "launch"})
            /\ recs' = [recs EXCEPT ![1].timedOut = TRUE]
            /\ UNCHANGED <<claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                           branch, base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* World: the coordinator is interrupted. Worker loss is a distinct WCrash.
WOStop == /\ Event("ostop") /\ \E o \in Orchs : opc[o] \in {"read", "wait"} /\ opc' = [opc EXCEPT ![o] = "gone"]
          /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                         branch, base, nextC, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote orchestrate/SKILL.md: "If a live worker has lost its coordinator, restore the original coordinator and reconnect the worker."
\* World: the host in this scenario allows restoration.
OReconnect(o) ==
  /\ opc[o] = "gone" /\ Named(o) /\ LiveRun(o)
  /\ opc' = [opc EXCEPT ![o] = "wait"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* World: the deferred Ticket's condition comes true, or its source becomes readable and shows it met.
WCond == /\ Event("cond") /\ Signpost \in {"unmet", "unreadable"}
         /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                        branch, base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Not escalated, and any automation claim cleared too"
\* Quote ticket-up/references/GITHUB_STORE.md: "removes the `escalated` label and any automation assignee"
WAnswer == /\ mark /\ mark' = FALSE /\ prOpen' = (prOpen \/ ~merged) /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
           /\ recs' = IF ~prOpen /\ ~merged /\ HasRec THEN [recs EXCEPT ![1].ready = None] ELSE recs
           /\ UNCHANGED <<closed, autoClosed, landedNow, merged, red, review, branch, base, nextC,
                          used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* World: a person adds a `Paused:` line to the effort's front item.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "| **Pause by a person** | An effort | A person, adding a `Paused:` line | Paused by a person, until a person removes the line |"
WPPause == /\ Event("ppause") /\ ppause' = TRUE
           /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                          base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                          label, picked, opause, failing, noted, svars>>
\* World: the person removes their line; only a person does.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Only a person removes a person's line"
WPUnpause == /\ Event("punpause") /\ ppause /\ ppause' = FALSE
             /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                            base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                            label, picked, opause, failing, noted, svars>>
\* World: a service the effort's Tickets need goes down, a cause no change to code fixes.
WOutage == /\ Event("outage") /\ failing' = failing \cup {"outage"}
           /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                          base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                          label, picked, ppause, opause, noted, svars>>
\* World: one external cause clears. For lost access a person restored it.
WUp == /\ Event("up") /\ \E c \in failing : failing' = failing \ {c}
       /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                      base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                      label, picked, ppause, opause, noted, svars>>
\* World: someone without authority to grant sets the grant state on an ungranted Ticket.
WForge == /\ Event("forge") /\ label = "none" /\ label' = "other"
          /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                         base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                         picked, ppause, opause, failing, noted, svars>>
\* World: a person withdraws the grant.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "| **Decline or withdraw** | Any | A person | Judged and ungranted, with any grant removed |"
\* Quote ticket-up/references/GITHUB_STORE.md: "A person withdraws a grant by removing the label"
WWithdraw == /\ Event("withdraw") /\ label # "none" /\ label' = "none"
             /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                            base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                            picked, ppause, opause, failing, noted, svars>>

\* A person, or a picker in their name, picks the Ticket and claims it.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "a picker never writes the claim as the automation identity"
\* Quote next-ticket/SKILL.md: "a claim written as the store config's automation identity — the account unattended runs claim with — would read as an interrupted unattended attempt, which unattended work then resumes on the Ticket the person is working"
\* Pre-fix: the picker writes its claim as the session's account, which is the automation identity.
PPick == /\ Event("pick") /\ ~closed /\ Unclaimed
         /\ claim' = (IF Old("pick") THEN "auto" ELSE "person") /\ picked' = TRUE
         /\ UNCHANGED <<recs, closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                        base, nextC, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                        label, ppause, opause, failing, noted, svars>>

\* The person who picked the Ticket starts a hand run on it, at most once.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "no live run of another named, unless the person says that run is gone"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The run claims, leaving a claim the person who started it holds in their name, writes its launch facts and is live"
\* Quote run-ticket/SKILL.md: "Without it, this is a hand run: mint a run ID and write the launch facts yourself"
HStart == /\ picked /\ rpc[Hand] = "none" /\ ~closed /\ ~NamedLive
          /\ LET r == <<Hand, n[Hand] + 1>> IN
             /\ n' = [n EXCEPT ![Hand] = @ + 1]
             /\ recs' = IF HasRec THEN [recs EXCEPT ![1] = [@ EXCEPT !.run = r, !.timedOut = FALSE, !.ended = FALSE]]
                         ELSE Append(recs, Rec(r, None, 0, 0, FALSE, FALSE))
          /\ claim' = IF claim = "none" THEN (IF NoAssign THEN "person" ELSE "auto") ELSE claim
          /\ rpc' = [rpc EXCEPT ![Hand] = "start"]
          /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch,
                         base, nextC, used, opc, saw, lview, rbase, rlocal, rmerged, bad, evars>>

\* World: a person reads the store through a picker, or asks a session to tidy it, once. It
\* closes in the person's name; autoClosed marks a close no person decided.
\* Quote ticket-up/references/TICKET_CONVENTION.md: "An open ticket whose pull request merged is the one it acts on: it records that landing and closes the ticket"
\* Quote next-ticket/SKILL.md: "record and close each Ticket whose pull request merged as it says"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "a picker or a session tidying the store, once it observes a landing row *Merge by a person* made"
\* Pre-fix: no picker records it.
PSort == /\ ~Old("handclose") /\ merged /\ landedNow /\ ~closed /\ ~mark /\ Event("sort")
         /\ closed' = TRUE /\ autoClosed' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
         /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
         /\ UNCHANGED <<landedNow, mark, prOpen, merged, red, review, branch, base, nextC, opc,
                        saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* World: a scheduler or a person starts the next orchestrator once another has stopped.
WOStart == /\ Event("ostart") /\ opc[Late] = "idle" /\ \E o \in Orchs : opc[o] = "gone"
           /\ opc' = [opc EXCEPT ![Late] = "read"]
           /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                          branch, base, nextC, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

---------------------------------------------------------------------------------------------
(* Standalone unattended run s — invoked directly with `--run <run ID>` without `orchestrate` *)

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "| **Bootstrap an unattended run** | Open, unescalated, unclaimed or held by automation, with no trusted attempt record yet |"
SReadBootstrap(s) ==
  /\ spc[s] = "init" /\ ~HasRec /\ ~closed /\ ~mark /\ claim # "person"
  /\ spc' = [spc EXCEPT ![s] = "claim"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted, sview, srep>>

\* Quote run-ticket/SKILL.md: "On an unattended `--run` run whose existing trusted record names another run ID, stand down without writing (row *Stand down*)"
\* Quote run-ticket/SKILL.md: "an unattended `--run` run obeys the escalation stop in rows *Bootstrap an unattended run* and *Stand down*"
SStandDown(s) ==
  /\ spc[s] = "init" /\ (HasRec \/ closed \/ mark \/ claim = "person")
  /\ spc' = [spc EXCEPT ![s] = "stopped"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted, sview, srep>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Held by automation; one trusted attempt record created naming that run ID, launch count one, `repairs a landing: no`, and start time (plus session if named), making the run live once the post-write read confirms the Ticket stays open, unescalated, held by automation, and its comment is first (in `attempt-record-only` mode, never adding or removing any venue claim or assignee, even transiently)."
\* Pre-fix: no post-write re-read after creating the attempt record (`standalone`); under `noassign_assign`, bootstrap still writes an automation venue claim in `attempt-record-only` mode.
SClaim(s) ==
  /\ spc[s] = "claim"
  /\ LET r == <<s, n[s] + 1>> IN
     /\ claim' = IF NoAssign /\ ~Old("noassign_assign") THEN claim
                 ELSE (IF claim = "person" THEN "person" ELSE "auto")
     /\ n' = [n EXCEPT ![s] = @ + 1]
     /\ recs' = Append(recs, Rec(r, None, 0, 0, FALSE, FALSE))
  /\ spc' = [spc EXCEPT ![s] = IF Old("standalone") THEN "launch" ELSE "verify"]
  /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch, base,
                 nextC, used, opc, saw, lview, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted, sview, srep>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "If the post-write read sees an earlier trusted attempt record, the run removes only its own non-first comment (leaving the automation claim intact) and stands down; if its own comment is first yet a post-write stop now holds (closed, escalated, or not held by automation), it deletes that just-created comment, drops any automation claim it applied when no other attempt record remains (never a person's), and stands down"
SVerify(s) ==
  /\ spc[s] = "verify"
  /\ IF Named(s) /\ ~closed /\ ~mark /\ HeldByAuto
     THEN /\ spc' = [spc EXCEPT ![s] = "launch"] /\ UNCHANGED <<recs, claim>>
     ELSE /\ recs' = SelectSeq(recs, LAMBDA x : x.run # RunOf(s))
          /\ claim' = IF ~NoAssign /\ Named(s) /\ Len(recs) = 1 /\ claim = "auto" THEN "none" ELSE claim
          /\ spc' = [spc EXCEPT ![s] = "stopped"]
  /\ UNCHANGED <<closed, autoClosed, landedNow, mark, prOpen, merged, red, review, branch, base,
                 nextC, used, opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted, sview, srep>>

\* Quote run-ticket/SKILL.md: "On an unattended `--run` run with no trusted attempt record yet, establish the first attempt record (applying the venue claim only in default `venue` mode, never under `attempt-record-only`) under `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Bootstrap an unattended run*, before starting work."
SLaunch(s) ==
  /\ spc[s] = "launch"
  /\ rpc' = [rpc EXCEPT ![s] = "start"] /\ spc' = [spc EXCEPT ![s] = "run"]
  /\ UNCHANGED <<recs, claim, closed, autoClosed, landedNow, mark, prOpen, merged, red, review,
                 branch, base, nextC, used, opc, saw, lview, n, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted, sview, srep>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Escalated: the escalation record and mark first, then clear readiness and release the automation claim."
SEscalate(s) ==
  /\ Event("sescalate") /\ spc[s] = "run" /\ Named(s) /\ LiveRun(s) /\ prOpen /\ ~merged /\ ~mark /\ ~closed /\ HeldByAuto
  /\ mark' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
  /\ recs' = [recs EXCEPT ![1] = [@ EXCEPT !.ready = None, !.ended = TRUE]]
  /\ UNCHANGED <<closed, autoClosed, landedNow, prOpen, merged, red, review, branch, base, nextC,
                 opc, saw, lview, n, rpc, rbase, rlocal, rmerged, bad, evars>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The run instructed to land (an unattended run only when granted, or a hand run)"
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Before each in-place repair a landing `run-ticket` makes in steps 3 or 4, it sets `repairs a landing: yes` and computes the next launch count per *The attempt record*"
\* Pre-fix: no cap on in-place landing repairs (`sland_cap`).
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "While a pull request is open or draft, stay in the same thread."
\* Pre-fix: the run exits while it waits on review.
SLand(s) ==
  /\ spc[s] = "run" /\ rpc[s] = "ready" /\ "sland" \in Env
  /\ IF closed \/ ~HeldByAuto \/ (mark /\ ~Old("escalated")) \/ ~ReadyValid \/ ~Named(s) \/ Reopened
     THEN /\ spc' = [spc EXCEPT ![s] = IF Named(s) /\ prOpen /\ ~merged THEN "run" ELSE "stopped"]
          /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, rpc, srep>>
     ELSE IF merged /\ landedNow
     THEN /\ closed' = TRUE /\ autoClosed' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
          /\ spc' = [spc EXCEPT ![s] = "stopped"]
          /\ UNCHANGED <<mark, rpc, srep>>
     ELSE IF ~prOpen
     THEN /\ mark' = TRUE /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1] = [@ EXCEPT !.ready = None, !.ended = TRUE]] ELSE recs)
          /\ spc' = [spc EXCEPT ![s] = "stopped"]
          /\ UNCHANGED <<closed, autoClosed, rpc, srep>>
     ELSE IF ~Counts
     THEN UNCHANGED <<recs, spc, claim, closed, autoClosed, mark, rpc, srep>>
     ELSE IF TheRec.base # base \/ branch # TheRec.head \/ red
     THEN IF srep[s] < 3 \/ Old("sland_cap")
          THEN /\ rpc' = [rpc EXCEPT ![s] = "start"] /\ srep' = [srep EXCEPT ![s] = @ + 1]
               /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, spc>>
          ELSE /\ spc' = [spc EXCEPT ![s] = "decision"]
               /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, rpc, srep>>
     ELSE IF review
     THEN /\ spc' = [spc EXCEPT ![s] = IF Old("exit") THEN "stopped" ELSE "run"]
          /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, rpc, srep>>
     ELSE /\ spc' = [spc EXCEPT ![s] = "merge"]
          /\ UNCHANGED <<recs, claim, closed, autoClosed, mark, rpc, srep>>
  /\ sview' = [sview EXCEPT ![s] = IF HasRec THEN TheRec.head ELSE 0]
  /\ UNCHANGED <<landedNow, prOpen, merged, red, review, branch, base, nextC, used,
                 opc, saw, lview, n, rbase, rlocal, rmerged, bad,
                 label, picked, ppause, opause, failing, noted>>

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Merges with the head pinned"
SMerge(s) ==
  /\ spc[s] = "merge"
  /\ IF branch = sview[s] /\ prOpen /\ ~merged /\ ReadyValid /\ Named(s) /\ TheRec.base = base /\ Counts /\ ~red /\ ~review
        /\ ~closed /\ HeldByAuto /\ (~mark \/ Old("escalated"))
     THEN /\ merged' = TRUE /\ landedNow' = TRUE /\ closed' = TRUE /\ autoClosed' = TRUE
          /\ claim' = (IF claim = "auto" THEN "none" ELSE claim)
          /\ recs' = (IF HasRec THEN [recs EXCEPT ![1].ended = TRUE] ELSE recs)
          /\ bad' = (bad \/ mark) /\ spc' = [spc EXCEPT ![s] = "stopped"]
          /\ UNCHANGED failing
     ELSE /\ spc' = [spc EXCEPT ![s] = "run"]
          /\ UNCHANGED <<recs, merged, landedNow, closed, autoClosed, claim, bad, failing>>
  /\ UNCHANGED <<mark, prOpen, red, review, branch, base, nextC, used, opc, saw, lview, n,
                 rpc, rbase, rlocal, rmerged, label, picked, ppause, opause, noted, sview, srep>>

Next ==
  \/ \E o \in Orchs : ORead(o) \/ OAdopt(o) \/ OClaim(o) \/ OVerify(o) \/ OLaunch(o) \/ OWait(o) \/ OLand(o) \/ OMerge(o)
  \/ \E o \in Orchs : OReconnect(o) \/ OPause(o) \/ OLift(o) \/ OStopForPerson(o) \/ ORecordMerge(o)
  \/ \E s \in Solos : SReadBootstrap(s) \/ SStandDown(s) \/ SClaim(s) \/ SVerify(s) \/ SLaunch(s) \/ SEscalate(s) \/ SResume(s) \/ SLand(s) \/ SMerge(s)
  \/ \E r \in Runners : RStart(r) \/ RWork(r) \/ RPrePush(r) \/ RPush(r) \/ RWriteReady(r) \/ RClosed(r) \/ RMerged(r)
  \/ WPush \/ WBase \/ WBase2 \/ WRed \/ WReview \/ WApprove \/ WMark \/ WPrClose \/ WMerge \/ WClaim \/ WClose
  \/ WReopen \/ WCrash
  \/ WTimeout \/ WAnswer \/ WCond \/ WOStop
  \/ WPPause \/ WPUnpause \/ WOutage \/ WUp \/ WForge \/ WWithdraw \/ PPick \/ HStart
  \/ PSort \/ WOStart

Fair == /\ \A o \in Orchs :
             /\ WF_vars(ORead(o)) /\ WF_vars(OAdopt(o)) /\ WF_vars(OClaim(o)) /\ WF_vars(OVerify(o)) /\ WF_vars(OLaunch(o))
             /\ WF_vars(OWait(o)) /\ WF_vars(OLand(o)) /\ WF_vars(OMerge(o)) /\ WF_vars(OPause(o)) /\ WF_vars(OLift(o))
             /\ WF_vars(OReconnect(o)) /\ WF_vars(OStopForPerson(o)) /\ WF_vars(ORecordMerge(o))
        /\ \A s \in Solos :
             /\ WF_vars(SReadBootstrap(s)) /\ WF_vars(SStandDown(s)) /\ WF_vars(SClaim(s)) /\ WF_vars(SVerify(s))
             /\ WF_vars(SLaunch(s)) /\ WF_vars(SResume(s)) /\ WF_vars(SLand(s)) /\ WF_vars(SMerge(s))
        /\ \A r \in Runners :
             /\ WF_vars(RStart(r)) /\ WF_vars(RWork(r)) /\ WF_vars(RPrePush(r)) /\ WF_vars(RPush(r))
             /\ WF_vars(RWriteReady(r)) /\ WF_vars(RClosed(r)) /\ WF_vars(RMerged(r))

\* World: after an orchestrator and its worker are lost, their timeout eventually passes.
Spec == Init /\ [][Next]_vars /\ Fair
        /\ WF_vars(WTimeout /\ ((\E o \in Orchs : opc[o] = "gone")
                           \/ (\E s \in Solos : Owner(s) /\ rpc[s] = "dead")))

---------------------------------------------------------------------------------------------
(* Properties *)

\* Property: one attempt record decides the Ticket; a second comment with its marker lasts only
\* until its writer's re-read, which removes it.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Each Ticket has one attempt record"
OneAttemptRecord == Len(recs) <= 1 \/ (\E o \in Orchs : opc[o] = "verify") \/ (\E s \in Solos : spc[s] = "verify")

\* Property: a push lands on the branch only when it builds on the branch's head, so a push from
\* a run the record no longer names is rejected or is a commit the named run builds on.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "git rejects a push that does not build on the branch's head"
PushesBuildOnHead == [][\A r \in Runners : (rpc[r] = "push" /\ rpc'[r] = "prewrite") => branch = rbase[r]]_vars

\* Property: automation merges only at the head the record named when the lander read it.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Merges with the head pinned"
MergesOnlyRecordedHead == [][(\A o \in Orchs : (opc[o] = "merge" /\ opc'[o] # "merge" /\ ~merged /\ merged') => branch = lview[o])
                          /\ (\A s \in Solos : (spc[s] = "merge" /\ spc'[s] # "merge" /\ ~merged /\ merged') => branch = sview[s])]_vars

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Only trusted continuation can authorize reopening it."
\* WAnswer is the sole trusted continuation in the model.
ClosureRespected == [][~prOpen => (branch' = branch /\ (prOpen' => mark /\ ~mark'))]_vars

\* Quote run-ticket/SKILL.md: "A merge that completed just before a crash is durable progress."
MergePreserved == [][landedNow => (merged' /\ branch' = branch)]_vars

\* Property: automation closes a Ticket only after a landing observed since it was last opened.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A Ticket closes only after its landing is observed"
ClosedOnlyWhenLanded == autoClosed => landedNow

\* Property: automation never merges a Ticket that carries the escalation mark.
\* Quote ticket-up/references/TICKET_CONVENTION.md: "Unattended dispatch never touches a Ticket carrying the escalation mark"
NoLandWhileEscalated == ~bad

\* Holds docs/adr/20261021-the-north-star-opens-with-its-end-and-signposts-reopen-choices-and-deferred-work.md.
\* Property: a deferred Ticket is launched only after its condition reads as met at its source;
\* unmet or unreadable, it is never claimed.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A deferred Ticket whose source cannot be read is not ready"
LaunchedOnlyWhenMet == [][\A o \in Orchs : (opc[o] = "read" /\ opc'[o] = "claim") => (Signpost = "none" \/ CondReads = "met")]_vars

\* Property: every Ticket marked ready to land is landed, handed to a person through an
\* escalation record, taken by a person (claimed or closed), or held for a review only a person
\* gives, within the model's bound; or it waits on a person to land it or on its effort's pause.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "No Ticket keeps a landing turn while nothing works toward its landing."
\* An ungranted Ticket waits for a person to land it, and a held effort for its pause to lift.
ReadyResolves == [](ReadyValid /\ ~closed => <>(closed \/ mark \/ claim = "person" \/ review \/ ~Granted \/ Held
    \/ (IF HasRec THEN TheRec.run[1] \in Solos /\ "sland" \notin Env /\ NamedLive ELSE FALSE)))

\* Property: an orchestrator adopts a ready mark only from a holder that has stopped, so a Ticket
\* held ready to land never changes hands while its holder still checks in.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "so no other orchestrator adopts the mark while its holder checks in"
AdoptsOnlyFromAStoppedHolder == [][\A o \in Orchs : (opc[o] = "adopt" /\ opc'[o] = "read") => (~NamedLive /\ (TheRec.run[1] \notin Orchs \/ opc[TheRec.run[1]] = "gone"))]_vars

\* Property: a ready pull request held only for a review a person gives is never launched again.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "A ready pull request or drafted answer uses its existing held state instead; it is never redispatched merely because acceptance has not arrived."
HeldNotRedispatched == [][\A o \in Orchs : (opc[o] = "read" /\ opc'[o] = "claim") =>
    ~(ReadyValid /\ review /\ ~red /\ prOpen /\ ~merged /\ branch = TheRec.head /\ TheRec.base = base)]_vars

\* Holds docs/adr/20261108-the-ticket-protocols-moves-have-one-owning-table.md for the areas below.
\* Property: an orchestrator or unattended landing run lands a Ticket only when its grant counts by who set the grant state.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "never an orchestrator on an ungranted Ticket"
LandsOnlyGranted == [][(\A o \in Orchs : (opc[o] = "land" /\ opc'[o] = "merge") => Granted)
                    /\ (\A s \in Solos : (spc[s] = "run" /\ spc'[s] = "merge") => Granted)]_vars

\* Property: an orchestrator launches an unclaimed Ticket only when it is dispatchable: its grant
\* counts, or its author has write access.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "either granted, written by an author with write access to the repository"
LaunchesOnlyDispatchable == [][\A o \in Orchs : (opc[o] = "read" /\ opc'[o] = "claim" /\ Unclaimed) => (Granted \/ Writer)]_vars

\* Property: no orchestrator or standalone unattended run launches, bootstraps, adopts or lands a Ticket a person picked.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "**To recover**: held by automation, no live run"
NeverTakesAPick == [][(\A o \in Orchs : (opc[o] = "read" /\ opc'[o] \in {"claim", "adopt", "land"}) => ~picked)
                   /\ (\A s \in Solos : ((spc[s] = "init" /\ spc'[s] = "claim")
                                         \/ (spc[s] = "verify" /\ spc'[s] = "launch")
                                         \/ (spc[s] = "run" /\ spc'[s] = "merge")) => ~picked)]_vars

\* Property: a hand run stands down only when the record names another run or the Ticket is
\* closed, never on the claim of the person who started it.
\* Quote run-ticket/SKILL.md: "row *Hand run* for a hand run"
HandRunKeepsItsStartersClaim == [][(LiveRun(Hand) /\ rpc'[Hand] = "stopped") => (~Named(Hand) \/ closed)]_vars

\* Property: the pause applies to every Ticket.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Nothing starts in it — no launch, no landing turn."
NothingStartsWhilePaused == [][\A o \in Orchs : ((opc[o] = "read" /\ opc'[o] \in {"claim", "adopt", "land"})
                                              \/ (opc[o] = "verify" /\ opc'[o] = "launch")) =>
    ~Paused]_vars

\* Property: an effort stays paused while a cause an orchestrator paused it for still fails.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "That pause removed; the effort stays paused while any other stands"
PausedWhileACauseFails == noted \cap failing # {} => opause # {}

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Fix every required check on this pull request, even when it fails the same way on the target base."
\* In the inherited-only configuration a single worker has everything it needs to land.
InheritedLands == <>(closed /\ merged /\ ~red /\ (\A o \in Orchs : n[o] = 1))

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "While a pull request is open or draft, stay in the same thread."
\* A worker waiting for review or a grant cannot exit, even if nobody ever answers.
KeepsOpenRequest == \A s \in Solos : (Named(s) /\ ReadyValid /\ prOpen /\ ~merged)
                                    => (spc[s] # "stopped" /\ rpc[s] # "stopped")

\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Immediately before merging, recheck authority, head, base, checks and protections."
\* A person can merge independently in WMerge, so check the automated transitions only.
GreenAtMerge == [][(~merged /\ merged' /\ autoClosed') => (Granted /\ ~red /\ ~review)]_vars

\* Property: a person's merge of a pull request marked ready is recorded: the orchestrator closes
\* the Ticket, whether or not its grant counts, whoever holds the claim and under a pause too,
\* unless it is escalated.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "records it and closes the Ticket"
PersonMergeIsRecorded == [](merged /\ landedNow /\ ReadyValid /\ ~closed => <>(closed \/ mark))

\* Property: an orchestrator whose every pause waits on the person stops checking in.
\* Quote orchestrate/SKILL.md: "If only a person can resolve it, leave that cause on the list."
CheckInsEnd == \A o \in Orchs : [](opc[o] = "read" /\ WaitsOnPerson => <>(opc[o] = "gone" \/ ~WaitsOnPerson))

\* Property: a pause left standing is lifted once its cause is fixed and an orchestrator checks in.
\* Quote orchestrate/SKILL.md: "At start and each check-in test each cause and apply row *Lift a pause*."
LiftedOnceFixed == []((opause \ failing # {} /\ \E o \in Orchs : opc[o] \notin {"gone", "idle"}) =>
    <>(opause \subseteq failing))

\* Holds docs/adr/20261203-standalone-run-ticket-bootstraps-the-first-attempt-record.md for the standalone properties below.
\* Property: no orchestrator or standalone unattended run transitions from verify to launch while the Ticket is not held by automation.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "making the run live once the post-write read confirms the Ticket stays open, unescalated, held by automation, and its comment is first"
UnattendedLaunchesHeld == [][(\A o \in Orchs : (opc[o] = "verify" /\ opc'[o] = "launch") => HeldByAuto)
                          /\ (\A s \in Solos : (spc[s] = "verify" /\ spc'[s] = "launch") => HeldByAuto)]_vars

\* Property: a standalone unattended run that starts when a trusted attempt record already exists stands down without altering the record or the claim.
\* Quote run-ticket/SKILL.md: "On an unattended `--run` run whose existing trusted record names another run ID, stand down without writing (row *Stand down*)"
StandaloneStandsDownOnExisting == [][\A s \in Solos : (spc[s] = "init" /\ HasRec /\ spc'[s] # "init") => (spc'[s] = "stopped" /\ recs' = recs /\ claim' = claim)]_vars

\* Property: a standalone run that stands down during bootstrap leaves no attempt record of its own behind, never clears a person's claim, leaves the claim intact on duplicate-comment stand-down, and releases an automation claim only when its sole comment stood down.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "deletes that just-created comment, drops any automation claim it applied when no other attempt record remains (never a person's), and stands down"
StandaloneCleanupOnStandDown ==
  [][\A s \in Solos : (spc[s] = "verify" /\ spc'[s] = "stopped") =>
       /\ (\A i \in 1..Len(recs') : recs'[i].run # RunOf(s))
       /\ (claim = "person" => claim' = "person")
       /\ (~Named(s) => claim' = claim)
       /\ ((Named(s) /\ Len(recs) = 1 /\ claim = "auto") => claim' = "none")]_vars

\* Property: a standalone landing run never performs more than three in-place landing repairs.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Before a fourth repair, seek a decision under *Waiting and acceptance*."
LandingRepairsBounded == \A s \in Solos : srep[s] <= 3

\* Property: a fourth consecutive repair needs a decision while the worker retains automation ownership.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "The count alone never justifies abandoning work."
LandingRepairsWaitPastThree ==
  [][\A s \in Solos : (spc[s] = "run" /\ rpc[s] = "ready" /\ "sland" \in Env
                       /\ ~closed /\ prOpen /\ HeldByAuto /\ ~mark /\ ReadyValid /\ Named(s)
                       /\ ~Reopened /\ ~(merged /\ landedNow) /\ Counts
                       /\ (TheRec.base # base \/ branch # TheRec.head \/ red)
                       /\ srep[s] = 3 /\ spc'[s] # "run")
     => (spc'[s] = "decision" /\ ~mark' /\ HeldByAuto')]_vars

\* Property: an orchestrator that stands down during post-write verification removes only a non-first or brand-new first comment it created (never an existing record), never clears a person's claim, and in venue mode drops an automation claim only when its sole brand-new comment stood down.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "removing only a non-first or brand-new first comment you just created (never an existing record)"
OrchestratorCleanupOnStandDown ==
  [][\A o \in Orchs : (opc[o] = "verify" /\ opc'[o] = "read") =>
       /\ ((~saw[o] \/ ~Named(o)) => (\A i \in 1..Len(recs') : recs'[i].run # RunOf(o)))
       /\ ((saw[o] /\ Named(o)) => recs' = recs)
       /\ (claim = "person" => claim' = "person")
       /\ ((~NoAssign /\ ~saw[o] /\ Named(o) /\ Len(recs) = 1 /\ claim = "auto") => claim' = "none")]_vars

\* Property: no automated close or escalation transition ever clears a person's claim.
\* Quote ticket-up/references/GITHUB_STORE.md: "remove the automation assignee, never a person's"
PersonClaimNeverClearedByAutomation == [][claim = "person" => claim' = "person"]_vars

\* Property: an automated escalation clears readiness in the attempt record.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "the escalation record and mark first, then clear readiness"
EscalationClearsReady ==
  [][(~mark /\ mark' /\ HasRec /\ "mark" \notin (used' \ used)) => recs'[1].ready = None]_vars

\* Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md for the attempt-record-only properties below.
\* Property: under attempt-record-only mode, automation never writes an automation venue claim.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "Unattended moves never add or remove venue claims or assignees in this mode"
NoAssignNeverSetsAutoClaim == NoAssign => claim # "auto"

\* Property: under attempt-record-only mode, no unattended action ever mutates the venue claim; only a human claim, pick, or hand run may set it.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "in `attempt-record-only` mode, never adding or removing any venue claim or assignee, even transiently"
NoAssignNeverMutatesAssignee ==
  [][(NoAssign /\ claim' # claim) =>
       (claim = "none" /\ claim' = "person"
        /\ (("claim" \in (used' \ used)) \/ ("pick" \in (used' \ used)) \/ (rpc[Hand] = "none" /\ rpc'[Hand] = "start")))]_vars

\* Property: once a person holds the claim on a Ticket, no unattended run pushes commits or marks it ready.
\* Quote ticket-up/references/AUTOMATED_EXECUTION.md: "when a person holds the claim (except, on a hand run, the account the run writes as or the person who started it)"
UnattendedStandsDownOnPersonClaim ==
  [][\A r \in Orchs \cup Solos : (claim = "person" /\ rpc[r] \in {"prepush", "prewrite"} /\ rpc'[r] \in {"push", "ready"}) => FALSE]_vars
=============================================================================
