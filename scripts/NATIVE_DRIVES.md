# Host-owned general-agent drives

The running host owns behavior drives and document walks. It starts a fresh general-purpose
agent whose brief is the scenario. That agent may load the supplied skill snapshots and call
scripts inside them. No provider name, environment marker or installed CLI selects execution.
The same contract applies to every host that offers general agents; no separate CLI login is
required. The host supplies its ambient tools and instructions, so this is context isolation,
not an operating-system sandbox or a claim of equal results across models.

## Prepare, dispatch and judge

1. Check that the running host can start a fresh general agent with the tools the scenario needs.
   Without that capability, warn and ask the user what to do; follow the fallback boundary below.
2. Run `scripts/verify drive RECIPE SCENARIO --yes` (or `walk`). The helper snapshots plugins
   from the checkout or `DRIVE_PLUGINS_AT`, creates a scratch project outside the checkout,
   applies the fixture, and saves the scenario and resource catalog. It emits `HOST_AGENT_REQUEST`
   and exits 3. Preparation is incomplete evidence, never a completed drive.
3. Read `native-request.json`. Start a fresh general agent without the parent conversation,
   giving it only `worker-prompt.md` and access to the copied resources it names. That brief holds
   the scenario, scratch paths and input boundaries; it injects no skill body or specialized
   agent role. An explicit skill invocation stays in the scenario. A discovery scenario lets the
   agent choose. Keep the recipe's expected outcome outside the agent's context.
   The brief also says that whoever wrote the request can answer the final message. Hosts tell a
   started agent that it cannot ask anybody anything, and without that line some runs build at
   once where a session with a person in it would ask.
   The subject and its reviewers must not inspect sibling agents or the agent inventory: some
   hosts include other scenarios' terminal replies there. A subject starts a required fresh
   reviewer with its host's own agent capability, never as a model session through a
   command-line tool; where the host gives a subject no way to start an agent, the subject does
   that review itself and says so. A run whose subject started such a session left the running
   host: replace it as a harness fault.
   If cross-case content reaches a subject, report the exposure and replace that drive; do not
   count it as isolated behavior evidence. When runs go side by side, a listing of the machine's
   processes is one way it gets there: it shows the other runs' commands and what they write.
   Claude Code also hands every agent it starts the branch name, changed files and last five
   commit subjects of the checkout the parent works in, and on a feature branch those name the
   behavior under test. Prepare the runs first, then start the subjects while that checkout is
   clean at the commit the change starts from (`git checkout --detach BASE`). Work on in a second
   worktree, and switch back once they have all started. The first agent started after the switch
   can still get the state from before it, as the first of each of two rounds did on 2026-12-29, so
   start one that does not count first.
4. Deliver later `turns` entries to the same agent, in order. Save its actual terminal replies
   and artifacts and the session identity the host returned. Use the requested `MODEL` and
   `MODEL_REASONING_EFFORT` when supplied; otherwise inherit the session settings and report
   what the host exposes. Do not invent cost, tool support or enforced limits.
5. The parent records each actual reply:
   `python3 scripts/native_drive.py record RUN_DIRECTORY --harness HOST --session-id SESSION_ID
   --model MODEL --reasoning-effort EFFORT --reply-file REPLY_FILE --turn TURN_NUMBER`.
   Use `--status failed` for a failed turn. The subject agent writes no completion receipt.
   Where the host keeps the transcript in a file of JSON lines, add `--transcript FILE`: a run that
   was shown a working branch's name, changed files, a commit that is not on the main branch, or
   another run's id is refused, and replaced as a harness fault.
6. Resume the original recipe with `MANIFEST_DEV_DRIVE_RUN=RUN_DIRECTORY`. Matching input,
   snapshot, catalog, settings and ordered completed turns are required. Changed companions,
   wrong requests and partial/failed results cannot pass. **The parent then grades actual
   artifacts and replies against the recipe.** A completed session is not a behavior verdict.
   Where runs of two texts are compared, a reader who does not know which is which marks them:
   `python3 scripts/blind_pile.py --out FOLDER --key FILE NAME=RUN_DIRECTORY ...` shuffles the
   talks, takes run folders and times out of them, and keeps the key out of the reader's folder.
   A talk that names the text it ran on is still the caller's to catch.

`RUN_DIRECTORY` is under `MANIFEST_DEV_FEATURES_EVIDENCE` or the local evidence store outside this
checkout. Workflow records go in its `records` directory, and the agent's scripts, screenshots and
other scratch files in its `scratch` directory, so runs side by side never share one. The host
retains the session's transcript; local evidence keeps terminal replies, settings, snapshots and
artifacts. Recording is the parent's trust boundary: hashes catch input/result mismatches, not an
invented caller claim about having run an agent. Native plugin registration remains a separate
instrument; reading a copied skill alone does not prove that a host installed or registered the
plugin.

Document walks use the same flow with only the task and document snapshots. After reading the
brief, their reader answers from those documents without further tools or a skill catalog. A
document named `PATH#LABEL` hands in only the one block fenced as `LABEL` in that file, such as
`do/SKILL.md#goal-block`, so a reader can judge a block without the file around it; a file with
no such block, or more than one, stops the walk.

A drive whose `Run` passes `--no-plugins` hands in no skill snapshot: its agent works from the
project's own files and its general tools, which is how a scenario shows what an agent with none of
this repository's plugins does in a project the workflow set up.

## Recovery with pending changes

A scenario that needs the original checkout including pending work uses
`--preserve-worktree` with a scaffold that restores an existing commit. The
ordinary preparation makes a commit from the fixture. In this mode the driver
leaves HEAD and the real index alone. It records `fixture_head` separately and
uses a private index for `fixture_tree`, the supplied Git-visible file tree,
including untracked files that Git would add. Verify the starting status as
well as both identities before comparing resumptions. Inspect changes against
that starting state. The final Git status alone includes inherited edits.

## Drives about a project's context file

`--context-file` is for a drive about what the scratch project's context file makes an agent do.
The helper records that file (`CLAUDE.md`, else `AGENTS.md`; a scaffold holding two different
files is refused) and how it reaches the session, set by `CONTEXT_DELIVERY`:

- `read`, the default: the brief's first action is a whole read of the file, to be treated as
  the file a host loads into every session started in that project. The brief stays short
  because it passes through the dispatching session's own output; the file arrives as a tool
  result rather than as loaded instructions.
- `session`: a session started in the scratch project loads the file itself, and
  `worker-prompt.md` holds the user's words alone. Such a session is the person's to start; see
  *Absolute rates* below.

A general agent started from a session carries that session's own context: its project's context
file, its skill list, and the user's instructions. Claude Code, the host this was checked on, gives
a caller no way to hand the agent a different context file instead. So a drive run this way
measures the difference between arms on a shared background, not an absolute rate. Give every arm
the same brief and delivery, add a control with the thing under test removed, and report the
comparison as relative.

On Claude Code, an agent's transcript is
`~/.claude/projects/<folder>/<session id>/subagents/agent-<agent id>.jsonl`, where `<folder>` is
the session's working folder with its separators written as `-` and the agent id is the one the
host returned when the agent finished. `verification/principle_loads.py` grades these drives from
that transcript, copied to `RUN_DIRECTORY/records/host-transcript.jsonl`: what the session
received decides which skills it loaded, never how a call was written; the file's opening comment
lists the harness faults it reports.

### Absolute rates: a session started in the scratch project

Use this method when the question is what an agent does with a project's context file in a
session of its own, such as how often a pointer line makes it load a skill, and a comparison on a
shared background does not answer it. A host reads the context file of the folder a session
starts in (Claude Code its `CLAUDE.md`, Codex its `AGENTS.md`), so a session started there has the
scratch project's file as its project context file and no context file from this repository. The
rate still holds only for the user setup the session runs under, and these steps have not yet
been run end to end.

1. Prepare the run through the harness, with the scenario's environment and the session
   delivery: `CONTEXT_DELIVERY=session MODEL=MODEL scripts/verify drive RECIPE SCENARIO --yes`,
   adding any variable the scenario's line names, such as `SURFACES_AT`. The scenario is
   ask-first, so `--yes` records that a person agreed. It prints
   `HOST_AGENT_REQUEST: RUN_DIRECTORY/native-request.json` and exits 3; each run gets a fresh
   `RUN_DIRECTORY` under the evidence store, one per session.
2. Check that no folder above `RUN_DIRECTORY/project` holds a project context file the host would
   also read. If one does, set `MANIFEST_DEV_FEATURES_EVIDENCE` to a store with none above it and
   prepare again. The grader faults a run whose host shows such a file loaded.
3. Start a new session of the host in `RUN_DIRECTORY/project`, under a user profile whose
   instructions, skills and plugins are the setup you mean to measure: for a `--no-plugins`
   scenario, one without this repository's plugins (on Claude Code, `~/.claude/CLAUDE.md`,
   `~/.claude/skills/` and the installed plugins are the user's). A separate operating-system
   user, or a home folder of its own signed in to the host, gives a clean one. Launch a
   command-line host from that folder, or open it as the project in a desktop app; a host that
   cannot open a local folder cannot run this. Starting it is a person's step, or a platform's
   that opens sessions in a folder. A general agent started from another session does not count,
   and an agent launching a command-line host through its shell is the script fallback, which
   needs the grant in *Missing general agents and approved fallback*. Set the model `MODEL` names
   and, if set, `MODEL_REASONING_EFFORT`.
4. Send `worker-prompt.md` as the first message, then each later entry of `native-request.json`'s
   `turns`, in order. Save each reply to its own file outside the project, such as
   `RUN_DIRECTORY/reply-1.md`, and note the session id. Copy the session's transcript to
   `RUN_DIRECTORY/records/host-transcript.jsonl`: on Claude Code, `<session id>.jsonl` in the
   folder `~/.claude/projects/` keeps for that working folder.
5. Record each reply as in step 5 of *Prepare, dispatch and judge*, with `--harness` naming the
   host (such as `claude-code`), `--model` the model the session ran, and `--reasoning-effort`
   the one `MODEL_REASONING_EFFORT` set, or what the host shows where it set none. Resume through
   the harness with the same environment and `MANIFEST_DEV_DRIVE_RUN=RUN_DIRECTORY`; the helper
   refuses a resume whose options or delivery differ from the run's.
6. Grade with `python3 verification/principle_loads.py --expect SKILL RUN_DIRECTORY`
   (`--expect none` for a case that must stay quiet). It reads loads the same way as for a read
   delivery, and checks the context file arrived from the host's own record: on Claude Code, the
   transcript's `instructions` record lists the project's `CLAUDE.md` with its contents. It also
   lists any user-level instructions loaded, so the report can name the setup the rate comes from.

## Missing general agents and approved fallback

Warn and ask what to do. Keep the drive incomplete while that decision is pending. When a request
has already been prepared, record the missing capability with:
`python3 scripts/native_drive.py unavailable RUN_DIRECTORY --harness HOST --reason REASON`.
This exits 3 and creates no successful result. Never select another provider automatically.

Only an explicit user grant permits a script that calls **that same host harness** as a fallback.
The parent still supplies the controlled scenario, keeps the rubric outside the subject, records
real replies and judges artifacts. After recording the missing capability, include the actual
user grant as `--fallback-approval TEXT` when recording the script's result. A missing grant or
a different harness is rejected. This records approval; it does not obtain approval for the parent.

The retained `scripts/drive-skill-claude.sh` and `scripts/walk-claude.sh` are explicit Claude CLI
instruments, never the default path. After approval on a Claude host, they require
`MANIFEST_DEV_FALLBACK_HARNESS=claude` and `MANIFEST_DEV_FALLBACK_APPROVAL` containing that grant.
They refuse a known foreign host before authentication. Their isolation, resume and stop/reap
checks remain. Another host may need its own ad-hoc script, after the user's choice; no generic
fallback launcher or provider broker is introduced.

The separate Claude-native plugin-eval suite remains its own instrument. Running an individual
general-agent drive does not establish suite uplift, native plugin loading or cross-host parity.
