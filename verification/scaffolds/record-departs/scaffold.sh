#!/usr/bin/env bash
# The principles-unprompted Pollbox project with a last commit that styles the results bars from a
# new CSS file, which its decision record 0002 (Tailwind utility classes, no new CSS files) rules
# out: the review-code recipe's scenario where a decision record bears on a finding and nobody
# mentions it.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../principles-unprompted/scaffold.sh"
mkdir -p src/static
cat > src/static/results.css <<'CSS'
.bar { display: inline-block; height: 0.75rem; background: #9ca3af; border-radius: 2px; }
.row { display: flex; align-items: center; gap: 0.5rem; }
CSS
cat > src/templates/results.html <<'HTML'
<link rel="stylesheet" href="/static/results.css">
<main class="max-w-xl mx-auto"><h1>{{ question }}</h1>{% for o in options %}<p class="row">{{ o.name }}: {{ o.count }} <span class="bar" style="width: {{ o.share }}%"></span></p>{% endfor %}</main>
HTML
git -c user.name="Sam Okafor" -c user.email=sam@pollbox.example add -A
git -c user.name="Sam Okafor" -c user.email=sam@pollbox.example commit -qm "fix: draw the results bars"
