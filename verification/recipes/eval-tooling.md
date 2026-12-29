---
kind: suite
covers: scripts/evals, claude-plugins/manifest-dev/evals, tests/test_eval_cases.py, tests/test_eval_contract.py, tests/test_eval_outcomes.py, tests/test_eval_shared_graders.py, tests/test_figure_out_coverage.py, tests/eval_result_fixtures.py, tests/native_eval_fixture.py, tests/test_score_rounds.py, tests/test_extract_outputs.py, tests/test_drive_scripts.py
---
# Eval tooling and fixtures

Free checks for the Claude Code measurement path. Behavioral model quality still needs the
separate ask-first eval recipes. Run with the repository virtual environment active.

On any host, run `regression` and the three `-inventory` scenarios. Each inventory reads the
selected cases and graders and compiles their JavaScript regular expressions without calling
a model. Only the three `-preflight` scenarios check that the Claude Code parser accepts the
same inputs. Run those under Claude Code. They use a zero-dollar ceiling with scaffolds disabled
and launch no agent or judge.

## How a user reaches it

- `claude-plugins/manifest-dev/evals/READINESS.md` gives preflight, validation, extraction and comparison commands.

## Scenarios

### regression
Run: `.venv/bin/python -m pytest tests/test_eval_cases.py tests/test_eval_shared_graders.py tests/test_figure_out_coverage.py tests/test_eval_contract.py tests/test_eval_outcomes.py tests/test_score_rounds.py tests/test_extract_outputs.py tests/test_drive_scripts.py -q`
Proves: invalid or incomplete results fail, native normalization matches an independent fixture, extraction keeps run/source identity, protected final files reject any writer, scaffolds execute and case documentation stays synchronized.

### figure-out-inventory
Run: `.venv/bin/python scripts/evals/eval_contract.py inventory claude-plugins/manifest-dev -- --tag figure-out --ablation with-without --judge-model sonnet --scaffold`
Proves: the local reader can load the two-arm figure-out cases and compile their regular expressions.

### guard-inventory
Run: `.venv/bin/python scripts/evals/eval_contract.py inventory claude-plugins/manifest-dev -- --tag figure-out-plugin-only --ablation none --judge-model sonnet --scaffold`
Proves: the local reader can load the plugin-only guards and compile their regular expressions.

### define-inventory
Run: `.venv/bin/python scripts/evals/eval_contract.py inventory claude-plugins/manifest-dev -- --tag define --ablation with-without --judge-model sonnet --scaffold`
Proves: the local reader can load the two-arm define cases and compile their regular expressions.

### figure-out-preflight
Run: `scripts/evals/run_eval.sh --preflight tooling-figure-out evals/results/tooling/figure-out.json --tag figure-out --ablation with-without --judge-model sonnet --scaffold --max-cost-usd 205`
Proves: the selected both-arm figure-out instrument parses natively and its regexes compile before any paid launch; inventory prints the workload.

### guard-preflight
Run: `scripts/evals/run_eval.sh --preflight tooling-guards evals/results/tooling/guards.json --tag figure-out-plugin-only --ablation none --judge-model sonnet --scaffold --max-cost-usd 15`
Proves: the plugin-only guard instrument is valid without model calls.

### define-preflight
Run: `scripts/evals/run_eval.sh --preflight tooling-define evals/results/tooling/define.json --tag define --ablation with-without --judge-model sonnet --scaffold --max-cost-usd 65`
Proves: every selected define case and its artifact selectors load before spending.
