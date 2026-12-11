# Upgrading a project from v33: what v34 gives it

For each area the project keeps a principles skill for, matched to a starter set by what the skill
says it is for rather than its name (as `../PRINCIPLES_SKILLS.md` → *With skills already in place*
says), offer only the items below whose `Only where` condition holds for this project and whose
substance the skill does not already carry. Offer each sharpening in place, on the line nearest it,
rather than as a second line. Read the exact wording and conditions from `../starter-principles/`.

- **Architecture:**
  - *Added (conditional — `Only where separate teams, or separately released codebases, consume each other's published outputs:`):* the choice on how a published change reaches its consumers, shown as its two sides with the recommended one first — **Pin published revisions** by default, **Change producer and consumers together** where producer and consumers share one atomic build.
  - *Sharpened:* **Extend the existing concern owner** (not a part merely because its API is usable); **Shape for committed plans, not speculation** (pull a planned migration forward over a workaround on the path it retires); **Keep caller-specific choices with the caller**, offered with its new name **Keep caller-specific choices and vocabulary with the caller** (concepts and user-facing labels too); **Bound data-driven work** (each limit set once where it is owned, with no second cap at a caller that a verified queue, semaphore or autoscaler already holds).
- **Code:**
  - *Added:* **Verify external capabilities before mirroring patterns**.
  - *Sharpened:* **Fail visibly, never invent defaults** (a tolerated fallback signals itself as degraded and keeps the original failure readable).
- **Product:**
  - *Added:* **Unpack umbrella labels against live reality**.
  - *Added (conditional — `Only where the product has existing users or live metrics:`):* **Verify the gap and noise floor before acting**.
  - *Sharpened:* **Build for a real need** (question a stated requirement much of the work rests on when its reason is unstated).
- **Working practice:**
  - *Added:* **Price ownership cost, not build effort**.
  - *Added (conditional — `Only where agents act on ongoing reviewer, QA, stakeholder, or colleague-agent feedback:`):* **Fix real defects now; defer additions and nits**.
- **Agent behavior:** *Added (conditional — `Only where a model's verdict blocks, passes, or routes work:`):* **AI checks only tighten**.
- **Evaluation:**
  - *Added (conditional — `Only where the project builds or evaluates model-backed features:`):* **Match evaluation machinery to stakes**.
  - *Sharpened:* **Read the moving items before acting** (every arm that finished, not only the winner); **Pair target gains with opposite-failure checks** (also the outcome the metric stands for).
- **Writing:**
  - *Added:* **Reports end at the destination**.
  - *Added (conditional — `Only where the project documents tools, APIs, or external interfaces:`):* **Verify external schemas before documenting them**.
  - *Added (conditional — `Only where the project writes architecture docs, guides, or explanatory narratives:`):* **Explain systems as a problem-driven progression**.
  - *Sharpened:* **Write in the reader's vocabulary**, offered with its new name **Match the reader's vocabulary and detail level** (internal plumbing such as commit hashes, internal IDs and file paths stays out of non-technical text).
- **Design:** *Sharpened:* **Test against worst real content**, offered with its new name **Inspect real renders against worst real content** (checked in actual renders across target viewports, not judged from code).

For any area the project works in that no skill covers, name the area in one line, as a later setup
does.
