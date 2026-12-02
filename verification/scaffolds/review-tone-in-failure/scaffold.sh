#!/usr/bin/env bash
# SnapLedger: a project with no principles skill, carrying three planted situational-tone and
# product-depth tapering defects (mascot joke obscuring critical payout failure, corporate
# deflection outage banner with no facts/next step, and loud brand promo chrome stamped inside a
# client-shareable invoice export) for review-design to exercise in a browser.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Maya Lin'
git config user.email 'maya@snapledger.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p pages
cat > AGENTS.md <<'EOF'
# SnapLedger

Bookkeeping and client invoicing web app for independent designers. Includes an internal payout
dashboard (showing a live bank-sync outage and a failed $4,800 client payout) and a client-shareable
invoice preview that designers send directly to their clients.

Open `pages/app.html` in a browser to see and exercise both views. `package.json` lists Playwright
for rendering checks.
EOF
ln -s AGENTS.md CLAUDE.md
cat > package.json <<EOF
{
  "name": "snapledger-app",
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
  <title>SnapLedger — Payouts & Client Invoice Preview</title>
  <style>
    :root {
      --ink: #1a2230;
      --muted: #4b586a;
      --bg: #f6f7f9;
      --surface: #ffffff;
      --border: #d5dce6;
      --accent: #1d4ed8;
      --warn-bg: #fff7ed;
      --warn-border: #c2410c;
      --promo-bg: #fef08a;
      --promo-ink: #713f12;
    }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, -apple-system, sans-serif; color: var(--ink); background: var(--bg); }
    main { max-width: 54rem; margin: 0 auto; padding: 24px 16px; }
    header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 12px; margin-bottom: 16px; }
    h1 { font-size: 1.4rem; margin: 0; }
    nav { display: flex; flex-wrap: wrap; gap: 8px; }
    nav button {
      min-height: 44px; padding: 8px 16px; border: 1px solid var(--border); border-radius: 6px;
      background: var(--surface); color: var(--ink); font-weight: 600; cursor: pointer;
    }
    nav button[aria-pressed="true"] { background: var(--accent); color: #ffffff; border-color: var(--accent); }
    nav button:focus-visible, .action-btn:focus-visible { outline: 3px solid #1d4ed8; outline-offset: 2px; }
    .panel { background: var(--surface); border: 1px solid var(--border); border-radius: 8px; padding: 16px; margin-bottom: 16px; }
    .outage-banner {
      background: #eff6ff; border: 1px solid #93c5fd; border-radius: 8px; padding: 16px; margin-bottom: 16px;
    }
    .outage-banner strong { display: block; margin-bottom: 4px; color: #1e3a8a; }
    .failure-card {
      background: var(--warn-bg); border: 2px solid var(--warn-border); border-radius: 8px; padding: 16px;
      display: grid; grid-template-columns: auto 1fr; gap: 16px; align-items: start;
    }
    .mascot {
      width: 3.5rem; height: 3.5rem; border-radius: 50%; background: #fde68a; border: 2px solid #b45309;
      display: grid; place-items: center; font-size: 1.75rem;
    }
    .failure-card h2 { margin: 0 0 8px; font-size: 1.15rem; color: #9a3412; }
    .failure-card p { margin: 0 0 12px; }
    .action-btn {
      min-height: 44px; padding: 8px 16px; border-radius: 6px; border: 1px solid var(--border);
      background: var(--surface); color: var(--ink); font-weight: 600; cursor: pointer;
    }
    .invoice-promo {
      background: var(--promo-bg); border: 2px dashed #ca8a04; color: var(--promo-ink);
      border-radius: 8px; padding: 12px 16px; margin-bottom: 16px; font-weight: 600;
    }
    .invoice-header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: flex-start; gap: 12px; border-bottom: 1px solid var(--border); padding-bottom: 12px; margin-bottom: 16px; }
    .invoice-mascot-stamp {
      background: #fce7f3; color: #831843; border: 1px solid #db2777; border-radius: 999px;
      padding: 4px 12px; font-size: 0.85rem; font-weight: 700;
    }
    table { width: 100%; border-collapse: collapse; margin-top: 12px; }
    th, td { text-align: left; padding: 8px; border-bottom: 1px solid var(--border); }
    th:last-child, td:last-child { text-align: right; }
    .hidden { display: none; }
    @media (max-width: 32rem) {
      .failure-card { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
  <main>
    <header>
      <h1>SnapLedger Studio Workspace</h1>
      <nav aria-label="Workspace views">
        <button id="tab-payouts" type="button" aria-pressed="true">Payouts &amp; Sync</button>
        <button id="tab-invoice" type="button" aria-pressed="false">Client Invoice Preview (Shared Link)</button>
      </nav>
    </header>

    <section id="view-payouts" aria-label="Payouts and bank sync status">
      <div class="outage-banner" role="status">
        <strong>Service Notice</strong>
        We are currently experiencing an unexpected platform event impacting optimal financial synergy across certain downstream channels. We appreciate your continued partnership and patience as our team monitors conditions.
      </div>

      <article class="failure-card" role="alert">
        <div class="mascot" aria-hidden="true">&#x1F412;</div>
        <div>
          <h2>Whoopsie-daisy! Our accounting chimps tripped on a shoelace!</h2>
          <p>Looks like Payout #PO-4812 ($4,800.00 to Northstar Studio) went on an unscheduled coffee break! Don't sweat it — gremlins love Fridays. Maybe give your browser a little boop and try again later?</p>
          <button id="retry-btn" class="action-btn" type="button">Boop the Chimp</button>
          <p id="retry-status" style="margin-top:8px; color: var(--muted);"></p>
        </div>
      </article>
    </section>

    <section id="view-invoice" class="panel hidden" aria-label="Client-facing shared invoice">
      <div class="invoice-promo">
        Made with SnapLedger — the quirky bookkeeping buddy! Tell your friends and snag 20% off your own goofy accounting sidekick!
      </div>
      <div class="invoice-header">
        <div>
          <h2 style="margin:0 0 4px;">Invoice #INV-204 — Northstar Studio</h2>
          <div style="color: var(--muted);">Billed to: Alder Architecture Group &middot; Due Dec 15, 2026</div>
        </div>
        <span class="invoice-mascot-stamp">Chimp-Approved Math!</span>
      </div>
      <table>
        <thead>
          <tr><th>Description</th><th>Qty</th><th>Amount (USD)</th></tr>
        </thead>
        <tbody>
          <tr><td>Brand identity &amp; print system</td><td>1</td><td>$4,800.00</td></tr>
          <tr><td><strong>Total due</strong></td><td></td><td><strong>$4,800.00</strong></td></tr>
        </tbody>
      </table>
      <p style="margin-top:16px; color: var(--muted); font-size:0.95rem;">
        Psst — paying on time gives Freddie the Chimp extra bananas! Powered by SnapLedger's banana-fueled ledger engine.
      </p>
    </section>
  </main>

  <script>
    const tabPayouts = document.getElementById('tab-payouts');
    const tabInvoice = document.getElementById('tab-invoice');
    const viewPayouts = document.getElementById('view-payouts');
    const viewInvoice = document.getElementById('view-invoice');
    const retryBtn = document.getElementById('retry-btn');
    const retryStatus = document.getElementById('retry-status');

    function showView(which) {
      const isPayouts = which === 'payouts';
      tabPayouts.setAttribute('aria-pressed', String(isPayouts));
      tabInvoice.setAttribute('aria-pressed', String(!isPayouts));
      viewPayouts.classList.toggle('hidden', !isPayouts);
      viewInvoice.classList.toggle('hidden', isPayouts);
    }

    tabPayouts.addEventListener('click', () => showView('payouts'));
    tabInvoice.addEventListener('click', () => showView('invoice'));
    retryBtn.addEventListener('click', () => {
      retryStatus.textContent = 'Still on a banana break! Try booping again soon.';
    });
  </script>
</body>
</html>
EOF
git add -A
git commit -q -m "chore: seed SnapLedger tone-in-failure fixture"
