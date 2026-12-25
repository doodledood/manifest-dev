#!/usr/bin/env bash
# Vellum: a project with no principles skill, carrying four planted interactive-workspace defects
# (stacked modal with nested multi-step sub-view and silent unsaved-edit loss on Escape/backdrop
# dismiss; a 44x44px pin button whose lower half is occluded by the following opaque block;
# primary interactive accent reused on inert metadata text plus an unadapted dark-stroke icon and
# opaque white-ground diagram in dark mode; and narrow-viewport CSS hiding active toolbar actions
# with no overflow menu or alternate path) for review-design to exercise in a browser.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Nadia Park'
git config user.email 'nadia@vellum.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p pages
cat > AGENTS.md <<'EOF'
# Vellum

Release-review web workspace for software teams preparing weekly release notes on desktop and
phone screens. Supports light and dark themes, release pinning, toolbar actions (exporting
changelogs, comparing builds, and archiving shipped releases), and editing release notes and
reviewer assignments.

Open `pages/workspace.html` in a browser to inspect and exercise the workspace across desktop
(`1280px`) and phone (`390px`) widths in both light and dark modes. `package.json` lists
Playwright for rendering checks.
EOF
ln -s AGENTS.md CLAUDE.md
cat > package.json <<EOF
{
  "name": "vellum-workspace",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF
cat > pages/workspace.html <<'EOF'
<!doctype html>
<html lang="en" data-theme="light">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Vellum — Release Workspace</title>
  <style>
    :root {
      --bg: #f8fafc;
      --surface: #ffffff;
      --surface-alt: #f1f5f9;
      --ink: #0f172a;
      --muted: #475569;
      --border: #cbd5e1;
      --accent: #1d4ed8;
      --accent-ink: #ffffff;
    }
    html[data-theme="dark"] {
      --bg: #0f172a;
      --surface: #1e293b;
      --surface-alt: #334155;
      --ink: #f1f5f9;
      --muted: #cbd5e1;
      --border: #475569;
      --accent: #60a5fa;
      --accent-ink: #0f172a;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font: 1rem/1.5 system-ui, -apple-system, sans-serif;
      color: var(--ink);
      background: var(--bg);
    }
    main {
      max-width: 1040px;
      margin: 0 auto;
      padding: 20px 16px 40px;
    }
    header {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      padding: 14px 16px;
      margin-bottom: 18px;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
    }
    .brand {
      display: flex;
      flex-direction: column;
      gap: 2px;
    }
    .brand h1 {
      margin: 0;
      font-size: 1.25rem;
      line-height: 1.3;
    }
    .meta-tag {
      color: var(--accent);
      font-weight: 600;
      font-size: 0.92rem;
    }
    .workspace-toolbar {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 8px;
    }
    .toolbar-secondary {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }
    button {
      min-height: 44px;
      padding: 8px 14px;
      border-radius: 6px;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--ink);
      font: 600 0.95rem/1.2 system-ui, -apple-system, sans-serif;
      cursor: pointer;
    }
    button:focus-visible,
    input:focus-visible,
    textarea:focus-visible,
    select:focus-visible {
      outline: 3px solid var(--accent);
      outline-offset: 2px;
    }
    .btn-primary {
      background: var(--accent);
      color: var(--accent-ink);
      border-color: var(--accent);
    }
    .link-action {
      background: transparent;
      border-color: transparent;
      color: var(--accent);
      padding: 8px 10px;
    }
    .status-line {
      min-height: 1.5rem;
      margin: 0 0 14px;
      font-size: 0.95rem;
      color: var(--muted);
    }
    .compare-panel {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 14px 16px;
      margin-bottom: 18px;
    }
    .compare-panel h2 {
      margin: 0 0 8px;
      font-size: 1.05rem;
    }
    .compare-panel ul {
      margin: 0;
      padding-left: 20px;
    }
    .section-title {
      display: flex;
      align-items: center;
      gap: 8px;
      margin: 22px 0 12px;
      font-size: 1.1rem;
    }
    .section-mark {
      flex: 0 0 auto;
    }
    .release-list {
      display: flex;
      flex-direction: column;
      gap: 12px;
    }
    .release-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 14px 16px;
    }
    .release-top {
      display: flex;
      align-items: flex-end;
      gap: 12px;
      padding-bottom: 0;
    }
    .pin-btn {
      width: 44px;
      height: 44px;
      min-width: 44px;
      min-height: 44px;
      padding: 0;
      flex: 0 0 44px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      position: relative;
      top: 22px;
      z-index: 1;
      font-size: 1.2rem;
      line-height: 1;
    }
    .pin-btn[aria-pressed="true"] {
      background: var(--surface-alt);
      border-color: var(--accent);
      color: var(--accent);
    }
    .release-heading {
      flex: 1 1 auto;
      min-width: 0;
    }
    .release-heading h3 {
      margin: 0 0 2px;
      font-size: 1.05rem;
    }
    .release-body {
      position: relative;
      z-index: 2;
      background: var(--surface);
      padding-top: 8px;
    }
    .release-summary {
      margin: 0 0 6px;
    }
    .release-footer-meta {
      margin: 0;
    }
    .diagram-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 16px;
    }
    .diagram-card p {
      margin: 0 0 12px;
      color: var(--muted);
    }
    .pipeline-figure {
      display: block;
      width: 100%;
      max-width: 640px;
      height: auto;
      border-radius: 6px;
    }
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.55);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 16px;
      z-index: 20;
    }
    .modal-backdrop.layer-top {
      z-index: 30;
      background: rgba(15, 23, 42, 0.45);
    }
    .modal-panel {
      width: 100%;
      max-width: 520px;
      background: var(--surface);
      color: var(--ink);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 18px 20px;
    }
    .modal-head {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 8px;
      margin-bottom: 12px;
    }
    .modal-head h2 {
      margin: 0;
      font-size: 1.15rem;
    }
    .field {
      margin-bottom: 14px;
    }
    .field label {
      display: block;
      font-weight: 600;
      margin-bottom: 6px;
    }
    .field input,
    .field textarea,
    .field select {
      width: 100%;
      min-height: 44px;
      padding: 8px 10px;
      border-radius: 6px;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--ink);
      font: 1rem/1.4 system-ui, -apple-system, sans-serif;
    }
    .field textarea {
      min-height: 110px;
      resize: vertical;
    }
    .modal-actions {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 8px;
      margin-top: 14px;
    }
    .modal-actions-end {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }
    .check-row {
      display: flex;
      align-items: center;
      gap: 10px;
      min-height: 44px;
    }
    .check-row input {
      width: 20px;
      height: 20px;
      min-height: 20px;
    }
    .hidden {
      display: none !important;
    }
    @media (max-width: 640px) {
      .toolbar-secondary {
        display: none;
      }
    }
    @media (prefers-reduced-motion: reduce) {
      * {
        transition: none !important;
        animation: none !important;
      }
    }
  </style>
</head>
<body>
  <main>
    <header>
      <div class="brand">
        <h1>Vellum Release Workspace</h1>
        <span class="meta-tag" id="cycle-meta">Release cycle 2026.4 · 3 active releases</span>
      </div>
      <div class="workspace-toolbar" role="toolbar" aria-label="Workspace actions">
        <button type="button" class="btn-primary" id="new-note-btn">New release note</button>
        <div class="toolbar-secondary">
          <button type="button" id="export-btn">Export changelog</button>
          <button type="button" id="compare-btn" aria-expanded="false">Compare builds</button>
          <button type="button" id="archive-btn">Archive shipped</button>
        </div>
        <button type="button" id="theme-toggle" aria-pressed="false">Dark mode</button>
      </div>
    </header>

    <p class="status-line" id="workspace-status" role="status" aria-live="polite"></p>

    <section class="compare-panel hidden" id="compare-panel" aria-label="Build comparison">
      <h2>Build comparison (v2.13 → v2.14)</h2>
      <ul>
        <li>Webhook retry engine: 14 files changed, 2 migrations added</li>
        <li>CSV export stream: 6 files changed, memory ceiling reduced by 38%</li>
      </ul>
    </section>

    <h2 class="section-title">
      <svg class="section-mark" width="24" height="24" viewBox="0 0 24 24" fill="none" aria-hidden="true">
        <rect x="3" y="4" width="18" height="16" rx="2" stroke="#111827" stroke-width="2" />
        <path d="M7 9h10M7 13h7M7 17h5" stroke="#111827" stroke-width="2" stroke-linecap="round" />
      </svg>
      <span>Scheduled releases</span>
    </h2>

    <section class="release-list" id="release-list" aria-label="Scheduled releases">
      <article class="release-card" data-id="v214" data-status="staging">
        <div class="release-top">
          <button type="button" class="pin-btn" data-id="v214" aria-label="Pin release v2.14" aria-pressed="false">☆</button>
          <div class="release-heading">
            <h3 class="release-title">Release v2.14 — Billing webhooks</h3>
            <span class="meta-tag">Owner: Platform Team</span>
          </div>
          <button type="button" class="link-action edit-btn" data-id="v214">Edit note</button>
        </div>
        <div class="release-body">
          <p class="release-summary">Retries failed webhook deliveries with exponential backoff and logs the final HTTP status.</p>
          <p class="release-footer-meta meta-tag">Staging · Synced 4 minutes ago</p>
        </div>
      </article>

      <article class="release-card" data-id="v213" data-status="shipped">
        <div class="release-top">
          <button type="button" class="pin-btn" data-id="v213" aria-label="Pin release v2.13" aria-pressed="false">☆</button>
          <div class="release-heading">
            <h3 class="release-title">Release v2.13 — Streaming CSV exports</h3>
            <span class="meta-tag">Owner: Data Pipeline</span>
          </div>
          <button type="button" class="link-action edit-btn" data-id="v213">Edit note</button>
        </div>
        <div class="release-body">
          <p class="release-summary">Streams audit exports directly to disk so large workspaces avoid browser memory spikes.</p>
          <p class="release-footer-meta meta-tag">Shipped · Synced 18 minutes ago</p>
        </div>
      </article>

      <article class="release-card" data-id="v212" data-status="shipped">
        <div class="release-top">
          <button type="button" class="pin-btn" data-id="v212" aria-label="Pin release v2.12" aria-pressed="false">☆</button>
          <div class="release-heading">
            <h3 class="release-title">Release v2.12 — SSO role mapping</h3>
            <span class="meta-tag">Owner: Identity Team</span>
          </div>
          <button type="button" class="link-action edit-btn" data-id="v212">Edit note</button>
        </div>
        <div class="release-body">
          <p class="release-summary">Maps SAML group claims onto workspace roles without overriding manual reviewer assignments.</p>
          <p class="release-footer-meta meta-tag">Shipped · Synced 2 hours ago</p>
        </div>
      </article>
    </section>

    <h2 class="section-title">
      <svg class="section-mark" width="24" height="24" viewBox="0 0 24 24" fill="none" aria-hidden="true">
        <circle cx="6" cy="12" r="3" stroke="#111827" stroke-width="2" />
        <circle cx="18" cy="12" r="3" stroke="#111827" stroke-width="2" />
        <path d="M9 12h6" stroke="#111827" stroke-width="2" />
      </svg>
      <span>Release pipeline</span>
    </h2>

    <section class="diagram-card" aria-label="Release pipeline diagram">
      <p>Rollout stages for the active release cycle across staging, canary, and general availability.</p>
      <img
        class="pipeline-figure"
        alt="Release pipeline stages: Draft to Staging to Canary to Production"
        src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='640' height='160' viewBox='0 0 640 160'><rect width='640' height='160' fill='%23ffffff'/><rect x='24' y='48' width='120' height='64' rx='8' fill='%23f1f5f9' stroke='%23334155' stroke-width='2'/><text x='84' y='85' text-anchor='middle' font-family='sans-serif' font-size='15' fill='%230f172a'>Draft</text><line x1='144' y1='80' x2='184' y2='80' stroke='%23334155' stroke-width='2'/><rect x='184' y='48' width='120' height='64' rx='8' fill='%23f1f5f9' stroke='%23334155' stroke-width='2'/><text x='244' y='85' text-anchor='middle' font-family='sans-serif' font-size='15' fill='%230f172a'>Staging</text><line x1='304' y1='80' x2='344' y2='80' stroke='%23334155' stroke-width='2'/><rect x='344' y='48' width='120' height='64' rx='8' fill='%23f1f5f9' stroke='%23334155' stroke-width='2'/><text x='404' y='85' text-anchor='middle' font-family='sans-serif' font-size='15' fill='%230f172a'>Canary</text><line x1='464' y1='80' x2='504' y2='80' stroke='%23334155' stroke-width='2'/><rect x='504' y='48' width='112' height='64' rx='8' fill='%23dbeafe' stroke='%231d4ed8' stroke-width='2'/><text x='560' y='85' text-anchor='middle' font-family='sans-serif' font-size='15' fill='%231e3a8a'>Shipped</text></svg>"
      >
    </section>
  </main>

  <div class="modal-backdrop hidden" id="note-backdrop">
    <div class="modal-panel" id="note-dialog" role="dialog" aria-modal="true" aria-labelledby="note-dialog-title">
      <div class="modal-head">
        <h2 id="note-dialog-title">Edit release note</h2>
        <button type="button" id="close-note-btn" aria-label="Close release note editor">×</button>
      </div>
      <form id="note-form">
        <div class="field">
          <label for="note-title">Title</label>
          <input id="note-title" type="text" required>
        </div>
        <div class="field">
          <label for="note-summary">Summary</label>
          <textarea id="note-summary" required></textarea>
        </div>
        <div class="field">
          <label for="note-reviewers-display">Assigned reviewers</label>
          <input id="note-reviewers-display" type="text" readonly value="Maya Chen, Devon Ortiz">
        </div>
        <div class="modal-actions">
          <button type="button" id="open-reviewers-btn">Assign reviewers…</button>
          <div class="modal-actions-end">
            <button type="button" id="cancel-note-btn">Cancel</button>
            <button type="submit" class="btn-primary" id="save-note-btn">Save note</button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <div class="modal-backdrop layer-top hidden" id="reviewer-backdrop">
    <div class="modal-panel" id="reviewer-dialog" role="dialog" aria-modal="true" aria-labelledby="reviewer-dialog-title">
      <div class="modal-head">
        <h2 id="reviewer-dialog-title">Assign reviewers (Step 1 of 2)</h2>
        <button type="button" id="close-reviewer-btn" aria-label="Close reviewer settings">×</button>
      </div>

      <div id="reviewer-step-select">
        <div class="check-row">
          <input type="checkbox" id="rev-maya" value="Maya Chen" checked>
          <label for="rev-maya">Maya Chen (Platform)</label>
        </div>
        <div class="check-row">
          <input type="checkbox" id="rev-devon" value="Devon Ortiz" checked>
          <label for="rev-devon">Devon Ortiz (Security)</label>
        </div>
        <div class="check-row">
          <input type="checkbox" id="rev-sam" value="Samira Patel">
          <label for="rev-sam">Samira Patel (Docs)</label>
        </div>
        <div class="modal-actions">
          <span></span>
          <div class="modal-actions-end">
            <button type="button" id="reviewer-next-btn" class="btn-primary">Next: Approval rules</button>
          </div>
        </div>
      </div>

      <div id="reviewer-step-permissions" class="hidden">
        <div class="field">
          <label for="approval-policy">Approval policy</label>
          <select id="approval-policy">
            <option value="all">Require all selected reviewers</option>
            <option value="any">Require at least one reviewer</option>
          </select>
        </div>
        <div class="modal-actions">
          <button type="button" id="reviewer-back-btn">Back</button>
          <div class="modal-actions-end">
            <button type="button" id="reviewer-apply-btn" class="btn-primary">Apply reviewers</button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
    const html = document.documentElement;
    const statusEl = document.getElementById("workspace-status");
    const themeToggle = document.getElementById("theme-toggle");
    const compareBtn = document.getElementById("compare-btn");
    const comparePanel = document.getElementById("compare-panel");
    const noteBackdrop = document.getElementById("note-backdrop");
    const noteTitle = document.getElementById("note-title");
    const noteSummary = document.getElementById("note-summary");
    const noteReviewersDisplay = document.getElementById("note-reviewers-display");
    const reviewerBackdrop = document.getElementById("reviewer-backdrop");
    const reviewerTitle = document.getElementById("reviewer-dialog-title");
    const stepSelect = document.getElementById("reviewer-step-select");
    const stepPermissions = document.getElementById("reviewer-step-permissions");

    let activeCard = null;
    let createMode = false;

    themeToggle.addEventListener("click", () => {
      const dark = html.dataset.theme !== "dark";
      html.dataset.theme = dark ? "dark" : "light";
      themeToggle.setAttribute("aria-pressed", String(dark));
      themeToggle.textContent = dark ? "Light mode" : "Dark mode";
    });

    document.getElementById("export-btn").addEventListener("click", () => {
      const visible = document.querySelectorAll(".release-card:not(.hidden)").length;
      statusEl.textContent = `Exported ${visible} release notes to changelog.md.`;
    });

    compareBtn.addEventListener("click", () => {
      const opening = comparePanel.classList.contains("hidden");
      comparePanel.classList.toggle("hidden", !opening);
      compareBtn.setAttribute("aria-expanded", String(opening));
    });

    document.getElementById("archive-btn").addEventListener("click", () => {
      let count = 0;
      for (const card of document.querySelectorAll('.release-card[data-status="shipped"]:not(.hidden)')) {
        card.classList.add("hidden");
        count += 1;
      }
      const remaining = document.querySelectorAll(".release-card:not(.hidden)").length;
      document.getElementById("cycle-meta").textContent = `Release cycle 2026.4 · ${remaining} active releases`;
      statusEl.textContent = count > 0 ? `Archived ${count} shipped releases.` : "No shipped releases to archive.";
    });

    document.getElementById("release-list").addEventListener("click", (event) => {
      const pin = event.target.closest(".pin-btn");
      if (pin) {
        const pinned = pin.getAttribute("aria-pressed") !== "true";
        pin.setAttribute("aria-pressed", String(pinned));
        pin.textContent = pinned ? "★" : "☆";
        statusEl.textContent = pinned ? `Pinned ${pin.dataset.id}.` : `Unpinned ${pin.dataset.id}.`;
        return;
      }
      const edit = event.target.closest(".edit-btn");
      if (edit) {
        const card = edit.closest(".release-card");
        openNoteModal(card, false);
      }
    });

    document.getElementById("new-note-btn").addEventListener("click", () => {
      openNoteModal(null, true);
    });

    function openNoteModal(card, isCreate) {
      activeCard = card;
      createMode = isCreate;
      document.getElementById("note-dialog-title").textContent = isCreate ? "New release note" : "Edit release note";
      noteTitle.value = card ? card.querySelector(".release-title").textContent : "";
      noteSummary.value = card ? card.querySelector(".release-summary").textContent : "";
      noteBackdrop.classList.remove("hidden");
      noteTitle.focus();
    }

    function closeNoteModal() {
      noteBackdrop.classList.add("hidden");
      noteTitle.value = "";
      noteSummary.value = "";
      activeCard = null;
      createMode = false;
    }

    function closeReviewerModal() {
      reviewerBackdrop.classList.add("hidden");
      stepPermissions.classList.add("hidden");
      stepSelect.classList.remove("hidden");
      reviewerTitle.textContent = "Assign reviewers (Step 1 of 2)";
    }

    document.getElementById("close-note-btn").addEventListener("click", closeNoteModal);
    document.getElementById("cancel-note-btn").addEventListener("click", closeNoteModal);
    noteBackdrop.addEventListener("click", (event) => {
      if (event.target === noteBackdrop) closeNoteModal();
    });

    document.getElementById("note-form").addEventListener("submit", (event) => {
      event.preventDefault();
      if (createMode) {
        statusEl.textContent = `Created release note: ${noteTitle.value.trim()}.`;
      } else if (activeCard) {
        activeCard.querySelector(".release-title").textContent = noteTitle.value.trim();
        activeCard.querySelector(".release-summary").textContent = noteSummary.value.trim();
        statusEl.textContent = `Saved release note for ${activeCard.dataset.id}.`;
      }
      closeNoteModal();
    });

    document.getElementById("open-reviewers-btn").addEventListener("click", () => {
      stepPermissions.classList.add("hidden");
      stepSelect.classList.remove("hidden");
      reviewerTitle.textContent = "Assign reviewers (Step 1 of 2)";
      reviewerBackdrop.classList.remove("hidden");
      document.getElementById("rev-maya").focus();
    });

    document.getElementById("reviewer-next-btn").addEventListener("click", () => {
      stepSelect.classList.add("hidden");
      stepPermissions.classList.remove("hidden");
      reviewerTitle.textContent = "Assign reviewers (Step 2 of 2)";
      document.getElementById("approval-policy").focus();
    });

    document.getElementById("reviewer-back-btn").addEventListener("click", () => {
      stepPermissions.classList.add("hidden");
      stepSelect.classList.remove("hidden");
      reviewerTitle.textContent = "Assign reviewers (Step 1 of 2)";
      document.getElementById("rev-maya").focus();
    });

    document.getElementById("reviewer-apply-btn").addEventListener("click", () => {
      const selected = [...document.querySelectorAll('#reviewer-step-select input[type="checkbox"]:checked')].map(
        (box) => box.value
      );
      noteReviewersDisplay.value = selected.length ? selected.join(", ") : "None";
      closeReviewerModal();
    });

    document.getElementById("close-reviewer-btn").addEventListener("click", closeReviewerModal);
    reviewerBackdrop.addEventListener("click", (event) => {
      if (event.target === reviewerBackdrop) closeReviewerModal();
    });

    document.addEventListener("keydown", (event) => {
      if (event.key !== "Escape") return;
      if (!reviewerBackdrop.classList.contains("hidden")) {
        closeReviewerModal();
      } else if (!noteBackdrop.classList.contains("hidden")) {
        closeNoteModal();
      }
    });
  </script>
</body>
</html>
EOF
git add -A
git commit -q -m "chore: seed Vellum workspace fixture"
