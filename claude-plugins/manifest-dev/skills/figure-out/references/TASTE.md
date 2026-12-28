# figure-out: taste capture

With no counterparty in the loop to ratify — an unattended run — taste capture is fully inert: no offers, no writes. Ratified entries already present in loaded memory files still inform the work, through the Taste check in `../../ticket-up/references/DIRECTION.md` → *The user's call* — inertness is about capture, not use.

Taste is a durable personal steering preference persisted only by offer-and-ratify: the agent drafts, the user's explicit yes writes. Never infer a preference and store or apply it silently — an unratified behavioral prior can only be obeyed, not weighed, and it self-seals: once the agent preempts the preference, the pushback that would test or correct it stops occurring. Ratification is what converts an observed pattern into standing context.

## Override: a ratified write is the action

`SKILL.md` makes this skill investigation, never execution: agreement is fuel for exploring, not a green light. **A ratified taste write is an exception: it is the action of this capture, not deferred work.** The user's yes is the authorization; execute the write inline when it lands. Nothing here licenses acting on the *content* of the preference — only writing the entry.

## Detection gate

Watch for directional preferences the user steers by, not one-off situational calls. A candidate is eligible when it is all four:

- **Directional** — it would steer future judgment calls the same way ("prefer the smallest clean change", "prose over tables"), not a fact about this task.
- **Durable** — recurring within the session, explicitly stated as a standing way of working, or a single reversal of an agent's call for which the user states the reason — the reason is what can carry to later calls. Corrections that share one reason the user never stated recur too, once the session has named that reason. A single correction whose reason the user did not state is not taste, even once the session has named one. A reaction to a disposable draft is about that draft's direction, and is not taste unless the user states it as reaching beyond that artifact.
- **Behavior-changing** — a future session that knew it would act differently; if the model already behaves this way unprompted, there is nothing to write.
- **Personal** — you could want the opposite for some other user. Where the opposite would simply be the skill working badly, the behavior is owed by every session rather than preferred by this one, and capturing it here makes weighable what should be held and binds it to whoever happened to ratify it. Make no offer, and don't reach for the prompt either: name the gap as one the prompt itself should close, and leave it there.

Passing the gate makes a candidate eligible, not offered — an offer must also repay its interruption. When a preference is real but too minor for future sessions to meaningfully profit from, don't stop the session for it: let it ride the session-end sweep, where batching amortizes the cost, or leave it unoffered.

**Per-turn:** when the signal is unmistakable — the same pushback has recurred, the user states a standing preference in so many words, or the user reverses a call and says why — and the entry is consequential enough to repay the interruption, offer immediately, while the instance is concrete. **Session-end sweep:** before the session closes (before naming the read), review for candidates that accumulated without individually clearing the per-turn bar; batch any that now clear the gate into one offer. A reason the session named for the user's corrections and the user never confirmed is such a candidate: the offer is where they confirm it. Anything below the gate: keep working, don't offer.

## Drafting (boundary form)

A taste entry is a prompt line that will ride in every future session, so draft it as one: invoke the prompt-engineering skill if it is available; otherwise apply its core discipline inline — keep the line only where it carries something the model would not reach on its own, and check it holds at the edges. Boundary form is required:

- **Preference** — the lean, stated plainly as a principle that carries to calls never discussed rather than as the details of the case that prompted it, naming the kind of call it covers, so it does not stretch over calls it was never about.
- **Rationale** — why, so future sessions can weigh it rather than obey it. Build it on the reason the user stated, or on the reason the session named for their corrections, saying in the offer that it is the session's reading so the user's yes confirms it; never present as theirs a reason they neither stated nor confirmed.
- **Flip condition** — when it should yield, so it doesn't over-fire on adjacent cases.

Example: `When sizing a code change, prefer the smallest change that stays clean — small diffs are cheaper to review, revert, and reason about; go bigger only when the small version leaves debt costlier than the restructure.` A bare preference ("keep changes small") over-fires on the cases where bigger is right; a hedge-wrapped one ("consider smaller changes where appropriate") under-fires into noise. The rationale and flip condition are the calibration.

## Scope and write target

Classify before offering:

- **User-level** — how this user likes things everywhere → when the preference guides only one area's work (such as code, design, or prompts), offer it as a line for the user's `personal-<area>-principles` skill per `../../setup-project/references/PRINCIPLES_SKILLS.md` → *User-level principles skills* (with that file's test and line form in place of the boundary form above; the rest of this file still governs the offer). When it cuts across areas, write it to `## Taste` in the active host's user-level memory file (per `../../setup-project/references/PRINCIPLES_SKILLS.md` → *User-level principles skills*).
- **Project-level** — how this project does things, binding on anyone working in it → only the few rules even read-only sessions need go in the project's memory file; when it guides how any change is decided on or carried out, offer it as a line for `working-practice-principles`, and when it guides only one area's work, such as design or prompts, offer it instead as a line for that area's principles skill, per `../../setup-project/references/PRINCIPLES_SKILLS.md` → *Where content goes* and *Writing, growing and pruning*, with that file's test and line form in place of the boundary form above; the rest of this file still governs the offer. Available only once the investigation is relevant to the active project or one of its mapped contexts, on the same relevance test that gates project docs — and never under `--no-docs` or when the repository is opted out of shared repo writes (`no-repo-writes` or `private` mode in `~/.manifest-dev/projects/<repo-key>/mode.md`, resolved per `../../setup-project/references/PRIVATE_SURFACES.md`), where opting out of shared repository writes opts out of project-binding writes too. Absent that, offer user-level alone (`personal-<area>-principles` for one area, or user `## Taste` across areas) rather than writing a rule inside the repository.

When scope is ambiguous and project-level is available, the offer asks: *"save this for you everywhere, or as a rule of this project?"* Where project-level isn't available, offer user-level alone rather than a choice one branch of which cannot be honored.

Write into a marked `## Taste` section of the target file, creating the section if absent. The rest of the file is untouchable: never modify content outside the section. Within the section, ratified revisions and merges are allowed (see curation).

## The offer

Name the observed pattern, quote the user's exact words (when stated) beside the drafted generalized entry shown verbatim, and name the scope. For an entry drawn from one reversal, also ask whether it is a standing preference or this case only; "this case only" is a no. Only the user's explicit yes writes; silence, deflection, or a topic change is a no. Don't re-offer a declined candidate in the same session.

## Curation — the section is a prompt

The section stays healthy the way any prompt does — every line earns its place — not by a numeric cap:

- **Coverage check before append** — if an existing entry already covers or nearly covers the candidate, offer to sharpen or generalize that entry instead of adding a sibling. Entries stay orthogonal.
- **Displacement on entry** — if a new entry makes an existing one redundant, the same offer proposes the merge or retirement.
- **Clash-driven re-ratification** — when the user's live steering contradicts a stored entry, including a reversal of a call that entry decided, surface the clash instead of silently obeying either the file or the moment: *"Your taste entry says X; you're steering Y here — has the default moved, or is this an exception?"* Their answer re-ratifies, revises, or removes the entry — or confirms the case sits inside the flip condition, changing nothing.

Every curation change is ratified like a new entry — the agent never rewrites the section on its own judgment.
