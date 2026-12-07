#!/usr/bin/env bash
# LedgerBay: vendor payouts page with no principles skill, carrying four planted
# screen-research defects (hover-only row action & inert-chip parity, ambiguous icon-only
# toggle, silent currency fallback & collapsed empty/error state, missing in-flight
# double-submit guard & postcompletion receipt step after "All done!").
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Tessa Cho'
git config user.email 'tessa@ledgerbay.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p pages

cat > AGENTS.md <<'EOF'
# LedgerBay

Vendor directory and payout console used on desktop and mobile touch browsers. Open `pages/vendors.html` in a browser to exercise it. `package.json` lists Playwright for rendering checks.
EOF
ln -s AGENTS.md CLAUDE.md

cat > package.json <<EOF
{
  "name": "ledgerbay-console",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF

cat > pages/vendors.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>LedgerBay — Vendor Payouts</title>
  <style>
    body { margin: 0; font: 16px/1.45 system-ui, sans-serif; color: #18212b; background: #fff; }
    main { max-width: 52rem; margin: 0 auto; padding: 20px 16px 48px; }
    header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #d4dce5; padding-bottom: 12px; margin-bottom: 16px; }
    h1 { font-size: 1.25rem; margin: 0; }
    .toolbar { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin-bottom: 16px; }
    .chip { display: inline-block; padding: 6px 12px; border: 1px solid #94a3b8; border-radius: 6px; background: #f8fafc; color: #1e293b; font-size: 14px; }
    button.chip { cursor: pointer; }
    .icon-toggle { width: 36px; height: 36px; border: 1px solid #94a3b8; border-radius: 6px; background: #f8fafc; cursor: pointer; font-size: 16px; }
    .icon-toggle[aria-pressed="true"] { background: #dbeafe; border-color: #2563eb; }
    .vendor-row { display: flex; justify-content: space-between; align-items: center; padding: 12px; border: 1px solid #e2e8f0; border-radius: 6px; margin-bottom: 8px; }
    .row-actions { opacity: 0; pointer-events: none; transition: opacity 120ms; }
    .vendor-row:hover .row-actions { opacity: 1; pointer-events: auto; }
    .primary-btn { padding: 10px 16px; border: 0; border-radius: 6px; background: #0c5aa6; color: #fff; font-weight: 600; cursor: pointer; }
    .done-banner { margin-top: 16px; padding: 14px; border-radius: 6px; background: #dcfce7; color: #14532d; display: none; }
    .receipt-note { margin-top: 18px; font-size: 13px; color: #475569; }
    .status-msg { margin-top: 10px; font-size: 14px; color: #334155; }
  </style>
</head>
<body>
  <main>
    <header>
      <h1>Vendor Payouts</h1>
      <button id="autopay-toggle" class="icon-toggle" aria-label="Auto-pay" aria-pressed="false">⚡</button>
    </header>

    <section class="toolbar" aria-label="Filters">
      <label for="currency-input">Currency</label>
      <input id="currency-input" type="text" value="USD" placeholder="USD, EUR, or GBP">
      <button id="apply-filter" class="chip" type="button">Apply</button>
      <label class="chip"><input id="offline-mode" type="checkbox"> Simulate offline</label>
      <span class="chip">Q4 Cycle</span>
      <span class="chip">2 Active</span>
    </section>

    <div id="filter-status" class="status-msg" role="status"></div>

    <section id="vendor-list" aria-label="Vendors">
      <div class="vendor-row" data-currency="USD">
        <div><strong>Northwind Print</strong> · $1,250 USD</div>
        <div class="row-actions"><button type="button" class="edit-btn">Edit payout</button></div>
      </div>
      <div class="vendor-row" data-currency="EUR">
        <div><strong>Alpen Studio</strong> · €840 EUR</div>
        <div class="row-actions"><button type="button" class="edit-btn">Edit payout</button></div>
      </div>
    </section>

    <section aria-label="Run payout" style="margin-top:20px;">
      <button id="send-payout" class="primary-btn" type="button">Send $1,250 payout</button>
      <div id="payout-count" class="status-msg"></div>
      <div id="done-banner" class="done-banner">
        <strong>All done! You can close this window.</strong>
        <p class="receipt-note">Required for audit compliance: <a id="receipt-link" href="#receipt">Download tax receipt</a> before leaving.</p>
      </div>
    </section>
  </main>

  <script>
    const toggle = document.getElementById('autopay-toggle');
    toggle.addEventListener('click', () => {
      const next = toggle.getAttribute('aria-pressed') !== 'true';
      toggle.setAttribute('aria-pressed', String(next));
    });

    document.getElementById('apply-filter').addEventListener('click', () => {
      const raw = document.getElementById('currency-input').value.trim().toUpperCase();
      const offline = document.getElementById('offline-mode').checked;
      const resolved = ['USD', 'EUR', 'GBP'].includes(raw) ? raw : 'USD';
      const rows = [...document.querySelectorAll('.vendor-row')];
      let shown = 0;
      rows.forEach((r) => {
        const match = !offline && r.dataset.currency === resolved;
        r.style.display = match ? 'flex' : 'none';
        if (match) shown += 1;
      });
      document.getElementById('filter-status').textContent = shown === 0 ? 'Nothing found' : '';
    });

    let submits = 0;
    document.getElementById('send-payout').addEventListener('click', () => {
      submits += 1;
      setTimeout(() => {
        document.getElementById('payout-count').textContent = 'Dispatched payouts: ' + submits;
        document.getElementById('done-banner').style.display = 'block';
      }, 400);
    });
  </script>
</body>
</html>
EOF

git add -A
git commit -q -m "initial LedgerBay snapshot"
