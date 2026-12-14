------------------------ MODULE RankPublication ------------------------
(* Two authorized reviewers each settle a different provisional ID. A single
   comment holds both decisions. Each read sees a complete creation order.
   Check safety even when a writer stops between any two steps. No assumption
   of eventual recovery. This tests the notice protocol, not venue consistency. *)
EXTENDS Sequences
CONSTANT Guarded
VARIABLES phase, notices, snapshot, order, confirmed
vars == <<phase, notices, snapshot, order, confirmed>>
Writers == {"a", "b"}

Init ==
  /\ phase = [w \in Writers |-> "start"]
  /\ notices = <<>>
  /\ snapshot = [w \in Writers |-> {}]
  /\ order = {}
  /\ confirmed = {}

\* Quote ticket-up/references/RANKED_BACKLOG.md: "Otherwise each contender posts its own temporary notice on the tracking issue"
Post(w) ==
  /\ phase[w] = "start"
  /\ notices' = Append(notices, w)
  /\ phase' = [phase EXCEPT ![w] = "read"]
  /\ UNCHANGED <<snapshot, order, confirmed>>

\* Quote ticket-up/references/RANKED_BACKLOG.md: "Only the deciding notice may proceed."
\* Pre-fix: relying on the revision check alone admits both writers.
MayWrite(w) == ~Guarded \/ Head(notices) = w

\* Quote ticket-up/references/RANKED_BACKLOG.md: "Within the venue's exclusion or conditional write, re-read the trusted base, its revision and live inputs."
ReadBase(w) ==
  /\ phase[w] = "read" /\ MayWrite(w)
  /\ snapshot' = [snapshot EXCEPT ![w] = order]
  /\ phase' = [phase EXCEPT ![w] = "check"]
  /\ UNCHANGED <<notices, order, confirmed>>

\* Quote ticket-up/references/RANKED_BACKLOG.md: "before reading the base for publication and again just before writing."
CheckBase(w) ==
  /\ phase[w] = "check" /\ MayWrite(w) /\ snapshot[w] = order
  /\ phase' = [phase EXCEPT ![w] = "write"]
  /\ UNCHANGED <<notices, snapshot, order, confirmed>>

\* World: PATCH replaces the entire comment, even if someone wrote since CheckBase.
Replace(w) ==
  /\ phase[w] = "write"
  /\ order' = snapshot[w] \cup {w}
  /\ phase' = [phase EXCEPT ![w] = "verify"]
  /\ UNCHANGED <<notices, snapshot, confirmed>>

\* Quote ticket-up/references/RANKED_BACKLOG.md: "Release your notice after readback and mark cleanup."
\* Quote ticket-up/references/RANKED_BACKLOG.md: "On conflict remove only your own notice and defer."
Finish(w) ==
  /\ \/ phase[w] = "verify"
     \/ phase[w] = "read" /\ ~MayWrite(w)
     \/ phase[w] = "check" /\ snapshot[w] # order
  /\ confirmed' = IF phase[w] = "verify" /\ order = (snapshot[w] \cup {w})
                   THEN confirmed \cup {w} ELSE confirmed
  /\ notices' = SelectSeq(notices, LAMBDA v : v # w)
  /\ phase' = [phase EXCEPT ![w] = "done"]
  /\ UNCHANGED <<snapshot, order>>

Next ==
  \E w \in Writers : Post(w) \/ ReadBase(w) \/ CheckBase(w) \/ Replace(w) \/ Finish(w)
Spec == Init /\ [][Next]_vars

\* Quote ticket-up/references/RANKED_BACKLOG.md: "Reapply changes by ID, preserving unrelated edits."
NoLostReview == confirmed \subseteq order
========================================================================
