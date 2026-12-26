First write the following to ./manifest.md, exactly as given:

````markdown
# Definition: A greeting script

## 1. Intent
- **Outcome:** A command-line caller can greet a person by name.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** The project has no way to greet someone by name from the command line.
- **Appetite:** One small script and its test; nothing else.
- **Out of bounds:** None beyond Appetite.
## 3. Deliverables

### Deliverable 1: greet.py

*What it is, and how it is exercised end-to-end:* a script run from the shell with a name.

#### AC-1.1 — It greets the name it is given

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

`python3 greet.py Ana` prints exactly `hello, Ana` and exits 0, and `python3 -m unittest test_greet` passes with a test that runs the script that way.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.
````

Then run /manifest-dev:do ./manifest.md --no-log
