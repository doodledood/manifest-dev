# Sourced first by every verification scaffold and fixture script. A scaffold writes its project into
# the current directory, so it runs only in a fresh scratch directory: one holding nothing but a
# .git directory with no commit yet, or nothing at all, in which case it makes the repository. Run
# by hand inside a checkout or a no-checkout clone, it would otherwise rename that repository's
# branch and commit over its files. A scaffold called by another runs this check too, so it is
# called before its caller writes or commits anything. The climb-copy and climb-number fixtures also
# create a bare remote beside the directory, at ../remote.git, which this check does not cover.
#
# The eval-case scaffolds under claude-plugins/manifest-dev/evals do not source this. The eval runner
# (`claude plugin eval`) runs them from a copy of the plugin, in a directory whose contents this
# repository does not set, so a sourced path breaks there and a refusal cannot be shown safe without
# a paid run. Closing them needs a refusal-only check written inline in each eval scaffold, with no
# repository creation, confirmed by one ask-first scaffolded case run of the eval suite
# (scripts/evals/run_eval.sh with --scaffold); the suite's preflight runs no scaffold.
# Other files: anything here but .git. find stops at the first entry, so no pipe can be cut short.
scaffold_guard_other=$(find . -mindepth 1 -maxdepth 1 ! -name .git -print -quit)
# History: a .git that is a file (a worktree), a HEAD with a commit, or any ref at all, which covers
# an orphan checkout and a repository that was initialised and then fetched into.
scaffold_guard_history=
if [ -e .git ]; then
  if [ ! -d .git ] || git rev-parse -q --verify HEAD >/dev/null ||
    [ -n "$(git for-each-ref --count=1)" ]; then
    scaffold_guard_history=yes
  fi
fi
if [ -n "$scaffold_guard_other" ] || [ -n "$scaffold_guard_history" ]; then
  echo "scaffold: run in an empty directory; it builds its own repository here" >&2
  exit 1
fi
unset scaffold_guard_other scaffold_guard_history
# Files git ignores beside the fixtures, such as bytecode a test run left there, are not fixture
# data, yet a scaffold's copy carries them into the project and its first commit, where a run finds
# and fixes them. Refuse while any are there rather than build a project the scenario never had.
scaffold_guard_ignored=$(git -C "$(dirname "${BASH_SOURCE[0]}")" ls-files --others --ignored \
  --exclude-standard --directory -- fixtures scaffolds)
if [ -n "$scaffold_guard_ignored" ]; then
  {
    echo "scaffold: files git ignores sit beside the fixtures, and a scaffold would copy them in:"
    echo "$scaffold_guard_ignored"
    echo "remove them with: git clean -fdX -- verification/fixtures verification/scaffolds"
  } >&2
  exit 1
fi
unset scaffold_guard_ignored
[ -d .git ] || git init -q
