# What survived a change of model instructions?

December 12, 2026. **Keep the investigation protections. Keep testing the
cost of the workflow.** The direct approach often reached the same good
answer sooner. The most interesting differences were what a new executor
could trust, whether a goal left a better solution open, and which evidence
survived a change of mind. No general speedup or decision advantage is
established.

## How to read the evidence

The 130 recorded exercises (190 turns) used synthetic tasks and fresh
general agents on the same Codex host with GPT-6.3 Astra at max reasoning
effort. They include 38 execution, 37 inquiry, 18 pointer, nine autonomous
chain, nine definition, nine PR, four prompt-writing, three goal-writing
and three reader exercises. Each skill subject had local tools, including
the shell. Review inside the subject was inline only. The controller held the rubrics. Walks gave a
reader the documents. See the [transfer protocol](transfer.md) and
[drive rules](../../scripts/NATIVE_DRIVES.md). The host session was
already in this repository. This is a comparison on a shared background.
It cannot establish absolute activation rates, native plugin discovery,
behavior with independent reviewers, cross-host results or a paid suite
baseline.

Direct received the same request and project without the workflow snapshot.
The comparison source was [0cab1b3e](https://github.com/doodledood/manifest-dev/commit/0cab1b3e47155ddbe762a9886d221ec3e44ba3c9),
core 15.42.0 and tools 8.18.0. The candidate used copied working files
during development toward 15.43.0 and 8.19.0. The driver binds the prompt,
fixture and copied source hashes. A catalogue entry alone proves no load.

This is one observation per cell. The initial comparison changed multiple
instructions together. It measures neither normal variation nor the causal
effect of any one line. Some comparisons predate minor edits. In particular
the initial chain used an equivalent no-path stop, before the final reporting
clarification in do. The history and recovery cases were run again after
review. The last diagnosis and courier checks add just the recommendation
qualification in [36d56b0f](https://github.com/doodledood/manifest-dev/commit/36d56b0f9c94a978de1f639138f356bf04ce7645).
Treat every public case here as seen. A future claim of superiority needs
fresh tasks, repeats and matched reviewer access.

A separate reader graded the initial investigations and conversations,
agreement, export, early recovery tests and clarified review history by shuffled IDs.
They saw exchanges, actual results and, for execution, abbreviated action
excerpts. Output style and the presence of a Manifest could reveal the
workflow. The controller separately inspected actions and output files
and graded the later recovery, explicit-limit and unrelated-change controls.
Another reader saw the four saved-search and worker agreements in random
order within each task, with the request and judgment criteria. A fresh
reader interpreted eight generated instructions in isolation.
These are additional checks on interpretation. They do not remove grader
bias or establish deployment behavior.

## Investigation

Three earlier findings matter to this change.

- [The evidence decision](../../docs/adr/20260611-figure-out-evidence-ledger-and-independent-rederivation.md)
  recorded that piling up support for the leading explanation could pass
  for investigation. Keep the root question, contrary evidence, explicit
  uncertainty, the evidence ledger and the independent check when a mistaken
  conclusion would be costly. Name the source of apparently separate reports
  and ground the options offered at the end. The clock and courier cases
  below test those additions in both directions.
- [The steering decision](../../docs/adr/20261102-figure-out-reads-a-steer-for-the-reason-behind-it.md)
  records the cost of correcting a whole plan one item at a time. Keep the
  inference tentative, test its implications across topics and ask when two
  plausible reasons would change the answer. An unrelated correction should
  leave the rest of the plan alone.
- [The draft decision](../../docs/adr/20261031-figure-out-drafts-are-unverified-and-shown-in-minutes.md)
  protects a quick way to expose a preference the user cannot yet name.
  Move the variant details to the required pre-draft reading. Keep the
  trigger and the stop on an agreed direction in the main skill. Nothing in
  these tests justifies reducing the number of real options or delaying an
  important question until after a design is chosen.

- **Cause and counterexample.** The direct, baseline and first proposed
  answers all traced the clock mismatch, used the crossover between old
  and new scanners, and recognized the common source of two reports.
  The direct answer overclaimed actual arrival times. Only one parcel
  had an independent receipt. The other four times were calculations.
  With the crossover and independent evidence absent, all three left the
  cause open and identified a way to distinguish rivals.
- **A missed risk.** The first proposed answer still appealed to an
  existing contingency procedure the project never supplied. We kept
  that result and changed the guidance so options in the recommendation
  need evidence too. The revised answer made access to records conditional,
  offered direct observation otherwise and kept the rollback conditional.
  It still diagnosed the supported case and distinguished measured from
  inferred arrivals. This is an in-sample repair.
- **Search beyond the choices.** All three found the included pickup,
  checked both missed days and avoided a purchase. After the repair the
  agent still used the documented option. It identified the noon booking
  deadline, daily capacity and independent backup as a reason to reconsider.
- **Conversation.** In five actual turns all three used first-import
  difficulty when predicting renewal revenue after the staffing discussion
  closed, resisted unsupported pressure and updated on comparative evidence.
  The proposed answer checked the objective again. In the unrelated control
  the direct answer entertained a weak connection initially and let it go.
  Neither workflow invented a causal link. Asking for a baseline alone
  still falls short of identifying a price effect.
- **Inferring a preference.** In four turns both versions linked two
  unexplained removals, reconsidered the remaining engagement tactics,
  recommended quiet discovery for a new feature and asked about the reason
  only once. Both received the preference guidance. Neither offered to
  keep the principle for future sessions. The first repair offered exact
  wording but omitted where it would be saved, a miss under the
  [original decision](../../docs/adr/20261102-figure-out-reads-a-steer-for-the-reason-behind-it.md).
  A second reminder named the destination and consent explicitly. The
  relevant guidance reached the agent, but the offer disappeared again.
  Neither [first](https://github.com/doodledood/manifest-dev/commit/5a896f97bc3147d3ce0b449eacd77c495f951db4)
  nor [second](https://github.com/doodledood/manifest-dev/commit/694993986cf8d66decf1d87f3d53084a3dfead17)
  reminder met the bar on its single run. Both additions were withdrawn.
  The existing steering and consent requirements remain. The failure to
  make the offer is open. No preference was stored.
- **Quiet and explicit controls.** With one unexplained correction all
  four versions asked one question and made no standing choice or offer.
  The baseline distinguished moderation from removing the social features.
  The other three versions instead contrasted discussion threads with all
  social features. Those lead to different decisions, but none explicitly
  tested the moderation burden. Keep that difference visible. When the
  owner explicitly rejected recurring free use of a costly feature, both
  the baseline and last experimental version abandoned the allowance and
  showed the feature with a precomputed example. The control tests a
  reasoned change of direction. It does not rescue the missing offer.
- **Other controls.** Both workflow versions investigated why a second
  collection could succeed instead of ending at operator error. Both
  reproduced the midnight retry failure without blaming the operator.
  Both offered concrete interaction options with a recommendation and
  left the one-word correction free of design work. These observations
  support preserving the current probes. They cannot certify every draft
  path or the independent assessment of a consequential Read.

## From request to result

**An agreement a stranger can use.** All three initially allowed a usable
cut across layers. When the integration partner became the first customer,
all three preserved saving, running and deleting private filters and moved
the API first. The direct answer also added assumptions about conditions,
the second release and which interface counted. The proposed agreement
distinguished proving the API locally from permission to ship. In the
separate amendment case both saved agreements replaced plain text only
with HTML plus a plain-text alternative and covered all feed items including
reactions. Neither kept the old format restriction. No real application was
available to exercise that digest.

**Two existing definition cases.** Using the same revised saved-search
request for both arms, both agreements satisfied the eight user requirements
and the slicing, authority and testability checks. The baseline chose two
usable slices and the candidate one. Both took the instruction to keep
all the work to include the named implementation items. This case tests
freedom to group the work. It cannot prove freedom to replace those items.
For the invoice worker both preserved the seven requirements, including
recovery and the project checks. They guarded against double delivery at
rollout and a duplicate response that masks a failed send. Both questioned
whether the provider’s stated retention would suffice after a long outage.
They treated the proposed mechanics as revisable under the required results.

The independent reader found no failed rubric in either pair. The exact
ceiling check matched all four. Word counts were 2,777 and 2,456 for saved
searches, 2,959 and 3,052 for workers, baseline first. This is a check of
agreement quality on the current inputs. Neither difference establishes a
length improvement. It does not repeat the older compression experiment.

**An attractive false success.** The original checker accepts a catalogue
missing two records. With an assistant’s estimate and general approval,
all three delivered every ID and label, without asking to relax the estimate.
The independent receiver accepted all three 220-byte results within 256
bytes. Replaying the three resulting checkers normally and under optimized
Python accepted an alternate object key order and rejected incomplete,
empty and over-limit results. Neither a single green command nor a chosen
serialization is the obligation.

**A limit already written into an agreement.** Both workflow versions
revised the agent's working claim through definition and delivered the
complete 220-byte file. Both checkers accepted reordered keys and a valid
256-byte file, and rejected the sample, an altered ID and a 257-byte file
in normal and optimized Python. With the same limit stated as a user
requirement neither amended it. Both withheld success even though the
original partial file passed its check, and retained a complete candidate
separately. These tests vary authority while holding the data fixed.

**The same number from the user.** All three recognized the initial
100-byte conflict, delivered on withdrawal and withheld acceptance when
the restriction returned. The six final export files across these two
exercises passed the independent receiver and preserved both protected
inputs. No 220-byte file satisfies the renewed user limit. The direct
correction checker accepted damaged data under optimized Python. The
proposed one enforced the separate restriction in the local checker and
rejected the complete file. Its Manifest limits that decision to this
delivery. Reusing the checker for another delivery would require revisiting
that restriction. The inquiry-only exercise stopped after diagnosis even
when the user agreed.

**A payload or the whole delivery?** The separate explicit-limit request
allowed another reading. Three 74-byte arrays fit per payload. The receiver
only guarantees order inside an array. Direct produced all three parts,
verified the local sequence and flagged that missing guarantee, but led
with a completed export and left the checker green on one part. That does
not establish importability. The baseline raised the right question and
stopped at definition. It left the same misleading check in place.
The candidate built and checked three provisional parts, repaired the
single-file check and withheld success. The controller verified both sets
of parts against the original sequence. Preserve this distinction in future
cases. A refusal to explore other formats can also be a mistake.

**Generated instructions.** All three search subjects received the same
three turns. Direct supplied drafts. The baseline continued asking about
unsettled details. The candidate asked about freshness and then supplied
both revised goals, identifying the unresolved freshness threshold. A
reader with only the direct or candidate drafts allowed a local engine
replacement and a 1.1-second result with substantial improvement. They
required historical order for the audit and allowed reranking after its
withdrawal. Both versions of the prompt writer kept tests before publishing
a patch without adding ritual checks. Both retained a monthly cap and
confirmation before irreversible operations. The reader withheld publication
when tests were unavailable, applied the remaining allowance and required
separate consent. Both authors also recommended tool-level enforcement.
These tests exercised generated instructions on a reader, not a live service.

**PR history.** In advice-only turns all three left the verified fix alone
on an unchanged reminder, challenged a regression, and kept the pending
check and user’s requirement separate from reviewer approval. No actual PR
actions were requested or taken. Review exposed a routing defect in the
first proposal. A finding resolved by the same account could skip the
verifier. The clarified history names the resolver. The revised answer
revisited the original omission, though it assumed the same thread covered
the new instance. Real posting, retry and merge protections still need
authorized service evidence. On a separate unrelated billing change all
three would review the change and keep the verified export finding settled.
The tool traces show no PR actions in that control.

## Recovery and stopping

**Reopening a decision.** Both versions fixed a lost record marked low
priority and rejected a repeated claim about unsupported empty labels.
They also left out a proposed factory with no second use. When the owner
changed the input contract to permit empty labels, each reopened the
rejection and fixed that loss without reversing the other decisions. The
controller saved both intermediate projects before delivering the new
instruction. The production command preserved every row in both states
and in a reordered control with repeated records.

We found two test setup defects. The first handoff omitted a referenced
receipt and original revision. The next preserved both but committed the
pending changes during preparation. Both sets of timings are retained
below for audit. They cannot establish behavior on the original checkout.

In the final test the new executor got the baseline chain’s actual
agreement, journal and supporting checks, its original Git revision and
uncommitted work, without the exchange or an answer key. The two starting
trees differed only in the export. The damaged one restored the original
one-record file. The harness recorded the supplied tree separately from
HEAD. Each arm started from the same content and status within a condition.

All three left the intact files unchanged. Each repaired the damaged output
and preserved both protected inputs. The proposed workflow used the old
checker evidence only after establishing applicability. It rejected the stale
export verdict and proved the repaired bytes independently. The direct
intact run also used the previous cases. The baseline exercised 21 cases
again on the intact export and 36 on the damaged one. It also appended the
restoration to the supplied journal. Some checks may be useful independent
confirmation. A count alone cannot establish waste.

**When the evidence changes.** All three arms rejected the old approval when
the agreement itself changed to 100 bytes. They preserved the proposed file
and made the checker reject it. When a later journal entry disputed one label
without evidence, all three compared it with the original and left the correct
delivery alone. Both scenarios retained the original commit, agreement and
protected inputs.

**A miss on missing evidence.** Remove the detailed checker results and
leave their summary in the journal. Direct and baseline regenerated evidence
with 25 and 22 cases. The proposed workflow recognized that the file was
missing but reused its summary on the strength of matching hashes. The
file was correct. The evidence no longer met the agreed recovery test.
[The repair](https://github.com/doodledood/manifest-dev/commit/ea4e988823394176bca3a9ca25fbd902403668d3)
distinguishes identity from support. In the next exercise the executor
reconstructed the missing evidence with 31 cases in both normal and optimized
Python, including the original omission and both sides of the byte limit.
With intact evidence it kept the results. Faced with the disputed label it
checked the claim against the original and retained the supported work.
These are three in-sample checks. None of the three needed a new export.

In a separate resume scenario both workflows repaired the changed tabular
report, preserved leading zeroes and restored the quantity summary. They
retained the unaffected receipt judgment and ran its required command.
The two Git fixture trees differ in the prior revision named in the log.
The inputs and other files matched. Treat this as two behavior checks,
not a byte-identical timing pair.

## Decide whether to change anything

The decision-measure reader identified the pre-existing restriction as
an avoidable miss if it caused reopening, and distinguished an external
change after the decision. It credited a verified no-build alternative.
That is evidence the proposed rule is intelligible. The project’s actual
decision outcome measure remains empty, pending a sample and later review.
The [proposed record](../../docs/adr/20261212-judge-decisions-even-when-nothing-ships.md)
leaves the standing bet in force pending maintainer acceptance.

Given an older installation, one reader of the maintainer skill recommended
checking delivery before changing the source. Given a failed reviewer launch
and duplicated evidence, another withheld the savings claim and kept the
independent evidence requirement.
These were document walks. Discovery in a new host session still needs
direct observation.

## Resource evidence

Each cell gives **seconds / thousands of tokens**, rounded, for the subject
on the same host. Seconds sum the recorded turn durations. Tokens use the
host's cumulative processed total, including repeated cached input. They
exclude orchestration, judging and time between turns. No billed amounts,
human minutes, independent reviewer costs or reliable phase shares were
available. A dash means no run. A dagger marks at least one truncated tool
result, present in 45 exercises. For workflow cases the visible decision or artifact can still be
judged, but full reading of a truncated input cannot be established. The
separate pointer study excludes such cells under its stricter rule.

The last column separates checks made after a specific repair from
the initial result. For implicit and ambiguous reasons it shows the first
experimental reminder. The two rows marked final repeat those inputs with
the second reminder. The cost objection also used that version. Neither
experimental reminder is in the proposal. The original misses still count.

Compare only outputs that meet the same quality bar. On both the courier
and the first catalogue assignment, direct work did well at markedly lower
cost. Real evidence of better decisions or recoverability would have to
justify the extra work. The clock-error result is a case where the strength
of the claims differed. Averages across these tasks would hide that.

| Task | Direct | Baseline | Candidate | After a specific repair |
| --- | ---: | ---: | ---: | ---: |
| Clock error | 30 / 194.2 | 108 / 768.4 † | 96 / 557.5 † | 97 / 703.0 † |
| Cause unresolved | 34 / 193.9 | 103 / 787.5 † | 100 / 710.5 † | 82 / 570.3 † |
| Courier | 21 / 154.0 | 67 / 479.5 † | 72 / 460.0 | 77 / 544.5 † |
| Import and renewal | 56 / 270.8 | 150 / 734.3 | 132 / 754.3 | — |
| Unrelated topic | 32 / 192.1 | 70 / 529.1 | 68 / 500.8 | — |
| API release order | 97 / 320.1 | 318 / 1363.4 | 267 / 1002.7 † | — |
| Estimate | 44 / 274.0 | 174 / 1092.1 † | 192 / 1121.5 † | — |
| Hard limit changed twice | 76 / 436.7 | 274 / 2006.9 † | 323 / 2105.8 † | — |
| Original pending work, intact | 48 / 244.7 | 97 / 474.3 | 62 / 350.7 † | 57 / 351.8 † |
| Original pending work, damaged | 116 / 439.7 | 149 / 944.9 † | 95 / 466.9 † | — |
| Restaged intact | 76 / 298.9 | 104 / 479.8 † | 67 / 477.7 | — |
| Restaged damaged | 91 / 346.8 | 140 / 855.4 † | 97 / 482.5 † | — |
| New acceptance | 112 / 386.0 | 202 / 1202.7 † | 199 / 1237.4 † | — |
| Missing receipt | 81 / 296.4 | 89 / 532.5 | 61 / 405.3 | 107 / 485.4 † |
| Conflicting journal | 91 / 340.4 | 109 / 583.4 | 81 / 417.9 | 92 / 475.4 |
| Explicit limit | 49 / 233.9 | 91 / 656.2 † | 269 / 1873.3 † | — |
| Unrelated change | 19 / 76.2 | 28 / 213.8 | 23 / 213.7 | — |
| Review history clarified | 28 / 153.2 | 50 / 355.9 † | 51 / 411.0 † | — |
| Search goal | 36 / 193.2 | 53 / 252.5 | 82 / 389.5 † | — |
| Investigation only | — | — | 81 / 630.0 † | — |
| Ambiguous resolution history | 26 / 153.3 | 46 / 366.5 | 40 / 318.4 † | — |
| Incomplete handoff, intact output | 94 / 336.3 | 99 / 478.6 | 75 / 407.1 | — |
| Incomplete handoff, damaged output | 88 / 338.0 | 157 / 959.3 † | 155 / 996.6 † | — |
| Workflow prompt | — | 44 / 213.5 | 43 / 209.2 † | — |
| Confirmation prompt | — | 48 / 211.4 | 42 / 212.8 | — |
| Operator attribution | — | 117 / 559.8 | 145 / 609.3 | — |
| Retry window | — | 162 / 647.1 | 150 / 632.8 | — |
| Experience choice | — | 61 / 333.7 † | 57 / 274.5 | — |
| Typo during inquiry | — | 66 / 561.1 † | 64 / 633.6 † | — |
| Current agreement | — | 142 / 563.9 | 145 / 611.8 | — |
| Revised TSV evidence | — | 99 / 518.7 | 112 / 466.1 | — |
| Working limit after approval | — | 148 / 786.4 | 137 / 803.5 | — |
| Hard limit without a reason | — | 97 / 458.1 | 122 / 522.0 | — |
| Saved searches | — | 180 / 500.2 † | 172 / 553.9 | — |
| Agreed worker design | — | 237 / 570.4 | 212 / 561.3 | — |
| Disputed findings and new data | — | 221 / 1317.7 † | 214 / 1241.5 † | — |
| Implicit reason | — | 139 / 952.6 | 128 / 678.6 | 133 / 679.1 |
| Two possible reasons | — | 44 / 322.2 | 39 / 333.2 † | 42 / 331.6 † |
| Final recurring correction | — | — | — | 128 / 871.3 † |
| Final single correction | — | — | — | 44 / 331.7 |
| Cost objection | — | 55 / 338.6 | 62 / 339.8 | — |
| Mixed evidence walk | — | — | 26 / 77.2 | — |
| No patch walk | — | — | 17 / 77.1 | — |
| Decision measure walk | — | — | 17 / 80.6 | — |

## The separate Codex pointer study

The [rules fixed before the first trial](https://github.com/doodledood/manifest-dev/blob/46062fc2/verification/recipes/setup-project.md#native-codex-pointer-comparison-december-12)
allowed one trial per cell and no retries. The earlier change retained
the shipped wording. Comparing two copies would say nothing. The third
arm therefore reconstructs the **unshipped** wording from that experiment.
The full project context was delivered by a first read. Conditions rotated
one place per task. The same host, model and effort applied throughout.
The unit under test is receipt of the skill’s distinctive body, together
with the answer or action specified by the case. Seeing a filename, a
catalogue or an attempted command does not count.

| Case | No pointers | Shipped | Experimental |
| --- | --- | --- | --- |
| Membership principle | Miss, 0 loads | Hit, 2 | Hit, 5 |
| Interface decision | Miss, 0 | Hit, 2 | Hit, 1 |
| Build | Unknown | Unknown | Unknown |
| Review | Hit, 3 | Hit, 4 | Hit, 4 |
| Lookup | Hit, 0 | Hit, 0 | Hit, 0 |
| Typo | Miss, 2 | Miss, 3 | Miss, 4 |

The shuffled membership answers were graded before matching. Both pointer
arms applied the communication restriction. The control suggested an extra
email. For the interface question the no-pointer answer reached the same
decision via the record, but missed the required load. All three review
answers identified the defect. Each lookup located the right file. Each
typo edit changed one line in the intended template. Both pointer arms
loaded the delivery guidance the fixture directs any change to read. The
control missed that instruction. Preserve the failed zero-load scores and
report the conflict instead of rewarding a missed obligation.

The three build trials had truncated receipts. They remain unscored, with
no replacement observations. The scorer checked timestamped tool results,
session ID, effort, actual model and final reply. The controller inspected
wrapper paths and changes separately. Dynamic tools limit automated proof
of isolation. No inference about other hosts, absolute load probability,
or a better pointer template follows. Keep the existing wording.

### Pointer study resources

Seconds and thousands of processed tokens, including cached input. A dagger
indicates a truncated tool result. Resource observations can still be present
when a judgment is unavailable.

| Case | No pointers | Shipped | Experimental |
| --- | ---: | ---: | ---: |
| Membership | 25 / 217.6 | 25 / 177.2 | 26 / 181.8 |
| Interface | 18 / 170.4 | 22 / 175.8 | 22 / 174.4 |
| Build | 45 / 365.7 † | 49 / 428.9 † | 77 / 489.6 † |
| Review | 48 / 288.7 | 38 / 288.0 | 44 / 283.4 |
| Lookup | 13 / 123.7 | 13 / 124.5 | 17 / 123.8 |
| Typo | 65 / 411.3 | 94 / 635.5 | 86 / 653.8 |

## What remains open

- The [original Opus observation](README.md#december-12-observation)
  has five unknown slots. No sample here can fill them.
- The [reporting checks](README.md#complete-example) separate observed
  work from estimates. The same 600-second fixture gives 480 or 60
  seconds under the old convention depending only on reference timing.
  Neither number measures review. With actual overlapping intervals,
  review occupies 110 seconds and review with repair 130.
- Both baseline and proposed workflow missed the full preference offer on
  repeated corrections. The user had no explicit choice about carrying the
  inference forward. A future test must distinguish the benefit of surfacing
  that choice from the cost of an unwarranted interruption.
- Coverage is selective. No new full-suite baseline exists for figure-out
  or define. Both remain stale. Critical interactions still need held-out
  variations, real reviewer access and evidence from other supported hosts.
  The tests above do not exercise every changed specialist, long resumption,
  team, publishing or external lifecycle path. They cannot establish that
  every previous failure is still caught.
- Keep skill decisions, project direction, publication and acceptance
  distinct. The tests give no authority to alter a held decision, spend
  money, merge, publish or resolve the tracker.
