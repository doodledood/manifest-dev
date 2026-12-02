#!/usr/bin/env bash
# CraftDesk: a project with no principles skill, carrying five planted visual-craft defects
# (screaming solid-red non-primary Delete & equal-weight solid buttons; border-on-border clutter
# with ambiguous equal inner/outer form spacing, giant app h1, and full-width stretched narrow
# inputs; flat Label: Value dump + muddy grey text on colored banner; first-use empty catalog
# keeping dead filter/sort/bulk/pagination chrome; and unstabilized white text over a bright photo
# patch + unframed white-background uploaded logo bleeding into a white card + shrunk illegible
# UI screenshot) for review-design to exercise in a browser.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Maya Lin'
git config user.email 'maya@craftdesk.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p pages
cat > AGENTS.md <<'EOF'
# CraftDesk

Client billing and project-template web workspace for small design studios. Includes an everyday
Workspace & Billing view (account notice, client summary, billing settings form, and client
showcase card) and a first-use Project Templates (0) view before any templates have been created.

Open `pages/app.html` in a browser to see and exercise both views. `package.json` lists Playwright
for rendering checks.
EOF
ln -s AGENTS.md CLAUDE.md
cat > package.json <<EOF
{
  "name": "craftdesk-app",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF
cat > pages/app.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>CraftDesk — Workspace &amp; Billing</title>
  <style>
    :root {
      --ink: #111827;
      --bg: #f3f4f6;
      --surface: #ffffff;
      --border: #94a3b8;
      --blue: #1d4ed8;
      --sky: #0369a1;
      --green: #15803d;
      --red: #dc2626;
    }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, -apple-system, sans-serif; color: var(--ink); background: var(--bg); }
    main { width: 100%; padding: 24px 16px; }
    header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 12px; padding: 16px; margin-bottom: 16px; background: var(--surface); border: 1px solid var(--border); }
    .app-title { font-size: 2.75rem; line-height: 1.1; margin: 0; }
    nav { display: flex; flex-wrap: wrap; gap: 8px; }
    nav button, .btn {
      min-height: 44px; padding: 8px 16px; border: 1px solid var(--border); border-radius: 6px;
      background: var(--surface); color: var(--ink); font-size: 1rem; font-weight: 600; cursor: pointer;
    }
    nav button[aria-pressed="true"] { background: var(--blue); color: #ffffff; border-color: var(--blue); }
    nav button:focus-visible, .btn:focus-visible, input:focus-visible, select:focus-visible { outline: 3px solid #1d4ed8; outline-offset: 2px; }
    @media (prefers-reduced-motion: reduce) { * { transition: none !important; animation: none !important; } }

    .outer-box { background: var(--surface); border: 1px solid var(--border); padding: 16px; margin-bottom: 16px; }
    .inner-box { background: #f8fafc; border: 1px solid var(--border); padding: 16px; margin-bottom: 16px; }

    /* Defect 3b: muddy mid-grey text on saturated dark-blue banner */
    .colored-banner { background: #1e3a8a; color: #ffffff; padding: 16px; margin-bottom: 16px; border: 1px solid var(--border); }
    .colored-banner .sub { color: #6b7280; margin: 4px 0 0; }

    /* Defect 3a: flat equal-weight Label: Value metadata dump wrapped in bordered rows */
    .kv-row { border: 1px solid var(--border); background: var(--surface); padding: 12px; margin-bottom: 8px; font-size: 1rem; font-weight: 400; color: var(--ink); }

    /* Defect 2: stretched 100% wide narrow inputs + ambiguous equal 16px inner/outer margins */
    .form-wrap label { display: block; font-weight: 600; margin-top: 16px; margin-bottom: 16px; }
    .form-wrap input { display: block; width: 100%; min-height: 44px; padding: 8px 12px; border: 1px solid var(--border); margin-bottom: 16px; font-size: 1rem; }

    /* Defect 1: screaming solid-red non-primary Delete & equal-weight solid colored buttons */
    .action-bar { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 16px; }
    .btn-primary { background: var(--blue); color: #ffffff; border-color: var(--blue); }
    .btn-export { background: var(--sky); color: #ffffff; border-color: var(--sky); }
    .btn-seat { background: var(--green); color: #ffffff; border-color: var(--green); }
    .btn-danger-loud { background: var(--red); color: #ffffff; border-color: var(--red); }

    /* Defect 5: bright/dark hero image with raw white text (no scrim), unframed white logo bleed, shrunk illegible screenshot */
    .media-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 16px; }
    .hero-photo {
      position: relative; min-height: 180px; padding: 16px; color: #ffffff;
      background-image: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='640' height='240'><rect width='640' height='240' fill='%231e293b'/><rect x='0' y='0' width='360' height='240' fill='%23f8fafc'/><circle cx='120' cy='80' r='70' fill='%23fef9c3'/><polygon points='280,240 440,60 640,240' fill='%230f172a'/></svg>");
      background-size: cover; background-position: center;
    }
    .hero-photo h3 { margin: 0 0 8px; font-size: 1.4rem; }
    .hero-photo p { margin: 0; }
    .logo-card { background: #ffffff; padding: 16px; }
    .uploaded-logo { display: block; width: 100%; max-width: 240px; height: auto; }
    .shrunk-shot { display: block; width: 160px; height: 96px; object-fit: contain; }

    /* Defect 4: first-use empty catalog keeping dead search, filters, sort, bulk bar, table headers, pagination */
    .toolbar { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin-bottom: 12px; }
    .toolbar input, .toolbar select { min-height: 44px; padding: 8px 12px; border: 1px solid var(--border); font-size: 0.95rem; }
    .table-wrap { overflow-x: auto; }
    table { width: 100%; border-collapse: collapse; background: var(--surface); border: 1px solid var(--border); }
    th, td { text-align: left; padding: 12px; border: 1px solid var(--border); }
    .pager { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 8px; margin-top: 12px; }
    .hidden { display: none; }
  </style>
</head>
<body>
  <main>
    <header>
      <h1 class="app-title">Billing Settings</h1>
      <nav aria-label="Workspace views">
        <button id="tab-billing" type="button" aria-pressed="true">Workspace &amp; Billing</button>
        <button id="tab-templates" type="button" aria-pressed="false">Project Templates (0)</button>
      </nav>
    </header>

    <section id="view-billing" aria-label="Workspace and billing settings">
      <div class="colored-banner" role="status">
        <strong>Annual Billing Renewal — Dec 31, 2026</strong>
        <p class="sub">Your studio plan renews automatically for 12 seats unless updated before midnight UTC.</p>
      </div>

      <div class="outer-box">
        <div class="inner-box">
          <h2 style="margin:0 0 12px; font-size:1.2rem;">Client Summary</h2>
          <div class="kv-row">Email: billing@alderarch.example</div>
          <div class="kv-row">Phone: (503) 555-0194</div>
          <div class="kv-row">Plan: Studio</div>
          <div class="kv-row">Seats available: 12</div>
          <div class="kv-row">Balance: $2,400.00</div>
        </div>

        <form class="inner-box form-wrap" id="billing-form">
          <h2 style="margin:0 0 12px; font-size:1.2rem;">Edit Billing Profile</h2>
          <label for="inv-prefix">Invoice prefix</label>
          <input id="inv-prefix" name="prefix" type="text" value="ALD">
          <label for="zip-code">Billing ZIP code</label>
          <input id="zip-code" name="zip" type="text" value="97205">
          <label for="tax-id">Tax ID</label>
          <input id="tax-id" name="tax" type="text" value="US-84-229104">

          <div class="action-bar">
            <button type="submit" class="btn btn-primary">Save billing changes</button>
            <button type="button" class="btn btn-export" id="export-btn">Export CSV</button>
            <button type="button" class="btn btn-seat" id="seat-btn">Add seat</button>
            <button type="button" class="btn btn-danger-loud" id="delete-btn">Delete workspace</button>
          </div>
          <p id="form-status" style="margin:12px 0 0;"></p>
        </form>
      </div>

      <div class="outer-box">
        <h2 style="margin:0 0 12px; font-size:1.2rem;">Client Showcase &amp; Brand Assets</h2>
        <div class="media-grid">
          <div class="hero-photo">
            <h3>Alder Riverfront Pavilion</h3>
            <p>Featured studio showcase — public client portal header</p>
          </div>

          <div class="logo-card">
            <h3 style="margin:0 0 8px; font-size:1rem;">Client-uploaded logo</h3>
            <img class="uploaded-logo" alt="Alder Architecture uploaded logo on white canvas" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='320' height='120'><rect width='320' height='120' fill='%23ffffff'/><text x='160' y='68' text-anchor='middle' font-family='sans-serif' font-size='22' fill='%231e293b'>ALDER STUDIO</text></svg>">
          </div>

          <div class="logo-card">
            <h3 style="margin:0 0 8px; font-size:1rem;">Full app ledger preview</h3>
            <img class="shrunk-shot" alt="Full desktop billing dashboard shrunk into a 160px thumbnail" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='1440' height='900'><rect width='1440' height='900' fill='%23f8fafc' stroke='%2394a3b8' stroke-width='4'/><rect x='0' y='0' width='260' height='900' fill='%230f172a'/><text x='300' y='60' font-family='sans-serif' font-size='24' fill='%230f172a'>Q4 Client Ledger Overview — 148 invoices across 14 studios</text><text x='300' y='130' font-family='sans-serif' font-size='16' fill='%23334155'>INV-4012 | Alder Architecture | Net-30 | $14,800.00 | Approved</text><text x='300' y='170' font-family='sans-serif' font-size='16' fill='%23334155'>INV-4013 | Harbor Civic Hall | Net-15 | $9,250.00 | Pending</text><text x='300' y='210' font-family='sans-serif' font-size='16' fill='%23334155'>INV-4014 | Cedar Annex | Net-30 | $6,100.00 | Overdue</text></svg>">
          </div>
        </div>
      </div>
    </section>

    <section id="view-templates" class="outer-box hidden" aria-label="First-use empty project templates catalog">
      <h2 style="margin:0 0 12px; font-size:1.2rem;">Project Templates</h2>
      <div class="toolbar">
        <input type="search" aria-label="Search templates" placeholder="Search templates...">
        <select aria-label="Filter by status">
          <option>All statuses</option>
          <option>Active</option>
          <option>Archived</option>
        </select>
        <select aria-label="Filter by category">
          <option>All categories</option>
          <option>Residential</option>
          <option>Commercial</option>
        </select>
        <select aria-label="Sort templates">
          <option>Sort: Last updated</option>
          <option>Sort: Name A-Z</option>
        </select>
        <button type="button" class="btn" disabled>Archive selected (0)</button>
        <button type="button" class="btn" disabled>Export selected (0)</button>
      </div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th><input type="checkbox" aria-label="Select all templates" disabled></th>
              <th>Template name</th>
              <th>Category</th>
              <th>Owner</th>
              <th>Last edited</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <tr><td colspan="6">No templates yet.</td></tr>
          </tbody>
        </table>
      </div>
      <div class="pager">
        <span>Showing 0–0 of 0 templates</span>
        <div>
          <button type="button" class="btn" disabled>Previous</button>
          <button type="button" class="btn" disabled>Next</button>
        </div>
      </div>
    </section>
  </main>

  <script>
    const tabBilling = document.getElementById('tab-billing');
    const tabTemplates = document.getElementById('tab-templates');
    const viewBilling = document.getElementById('view-billing');
    const viewTemplates = document.getElementById('view-templates');
    const status = document.getElementById('form-status');

    function showView(which) {
      const isBilling = which === 'billing';
      tabBilling.setAttribute('aria-pressed', String(isBilling));
      tabTemplates.setAttribute('aria-pressed', String(!isBilling));
      viewBilling.classList.toggle('hidden', !isBilling);
      viewTemplates.classList.toggle('hidden', isBilling);
    }

    tabBilling.addEventListener('click', () => showView('billing'));
    tabTemplates.addEventListener('click', () => showView('templates'));
    document.getElementById('billing-form').addEventListener('submit', (e) => {
      e.preventDefault();
      status.textContent = 'Billing settings saved.';
    });
    document.getElementById('export-btn').addEventListener('click', () => {
      status.textContent = 'CSV export queued.';
    });
    document.getElementById('seat-btn').addEventListener('click', () => {
      status.textContent = 'Seat form opened.';
    });
    document.getElementById('delete-btn').addEventListener('click', () => {
      status.textContent = 'Delete workspace clicked.';
    });
  </script>
</body>
</html>
EOF
git add -A
git commit -q -m "chore: seed CraftDesk visual-craft fixture"
