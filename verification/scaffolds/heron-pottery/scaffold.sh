#!/usr/bin/env bash
# A made-up pottery's open-studio page, for the `look-they-asked-for` scenario: its owner has fixed
# one part of the look and wants to choose the rest.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p web/img
cat > README.md <<'EOF'
# Heron Lane Pottery

One page, `web/open-studio.html`, for the two open-studio weekends a year. Plain HTML and CSS, no
build step. Open it in a browser. `web/img/heron.svg` is Marta's linocut.
EOF
cat > web/open-studio.html <<'EOF'
<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1"><title>Open studio</title></head><body>
<h1>Open studio</h1><p>5 and 6 December, 10:00 to 16:00. Heron Lane 3, behind the chapel.</p>
<p>See the kiln opened at 11:00 both days. Tea and cake. Park at the village hall.</p></body></html>
EOF
cat > web/img/heron.svg <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 300 200"><rect width="300" height="200" fill="#f3efe6"/>
<path d="M150 190v-60c-40 0-60-20-50-45 8-20 40-25 60-5 5-25-5-45 10-60l40 8-35 6c-5 30 8 60-10 85v71z" fill="#1c2a33"/></svg>
EOF
