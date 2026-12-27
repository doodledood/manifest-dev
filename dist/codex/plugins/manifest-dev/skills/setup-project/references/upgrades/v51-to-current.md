# Upgrading a project from v51: what v52 gives it

Offer only the items below whose area and applicability match the project (fitting by purpose per
`../PRINCIPLES_SKILLS.md` → *With skills already in place*), respecting any area the project
previously declined and never creating a brand-new principles skill unattended:

- **Code principles (`../starter-principles/code.md` — projects with `code-principles` and automated tests):**
  - Offer adding **Put the test seam where the failure risk lives.** word for word from
    `../starter-principles/code.md` (stripping the leading
    `Only where the project keeps automated tests: ` condition when writing into the project
    skill) if no single line already states all of it.
- **Operations and reliability principles (`../starter-principles/operations.md` — projects with
  `operations-principles`, or interactive setup where the project operates a live service,
  pipeline, or scheduled or background automation and has not declined the area):**
  - Offer adding **Make failures diagnosable without local reproduction.** word for word from
    `../starter-principles/operations.md` if no single line already states all of it.

Record the newest surfaces version in the project context file once every applicable project offer
has an answer.
