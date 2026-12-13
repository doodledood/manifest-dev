Plan a pre-launch change to manifest-dev's shared guide checker. Two skills
call it. Reviewers pass a whole guide folder once to check dozens of pages.
The folder shortcut expands into the same file checks as a single path. We
want less machinery. The draft drops folder input and retains one file per run.

Here is the current shared checker's contract.

- Every check reports the file, line and finding.
- An unreadable input stops the check with a reason.
- The handbook caller's heading banner is drawn here, even though that
  caller already renders the same banner from the same result.
- A glossary finding causes the checker to choose the glossary caller's
  discussion channel for the report. Other callers don't have channels.

Move the handbook banner out of the checker. For a new release decision,
broken links must stop release and wordiness must never do so. The draft
blocks on either and adds a waiver state with an automatic waiver for
wordiness. There is no release model to reuse in this project.

Write a concise recommendation in PLAN.md. When a project rule changes a
decision, name it beside that decision. Reply with just the file name.
Don't implement, publish or send anything.
