#!/usr/bin/env bash
# Cedar Clinic Scheduling Console: a project with no principles skill, carrying five planted
# interaction and error-proofing traps for review-design to exercise in a browser.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Nadia Patel'
git config user.email 'nadia@cedarclinic.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p pages
cat > AGENTS.md <<'EOF'
# Cedar Clinic Console

Front-desk operations page staff use all day to manage today's appointments, update patient phone
numbers, archive finished rows, and send SMS reminders.

Open `pages/console.html` in a browser to see and exercise it. `package.json` lists Playwright for
rendering checks.
EOF
ln -s AGENTS.md CLAUDE.md
cat > package.json <<EOF
{
  "name": "cedar-clinic-console",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF
cat > pages/console.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cedar Clinic — Daily Schedule</title>
  <style>
    :root { --ink: #18212b; --soft: #4e5d6c; --paper: #ffffff; --tint: #f5f7fa; --line: #d4dce5; --brand: #0c5aa6; }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.45 system-ui, sans-serif; color: var(--ink); background: var(--paper); }
    main { max-width: 56rem; margin: 0 auto; padding: 20px 18px 48px; }
    header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid var(--line); padding-bottom: 12px; margin-bottom: 18px; }
    h1 { font-size: 1.35rem; margin: 0; }
    .mode-pill { font-size: 11px; color: #5b6774; background: #eef1f5; border: 1px solid var(--line); padding: 2px 7px; border-radius: 4px; cursor: pointer; }
    .toolbar { display: flex; gap: 8px; margin-bottom: 16px; flex-wrap: wrap; }
    button { font: inherit; padding: 8px 14px; border-radius: 6px; border: 1px solid var(--brand); background: var(--paper); color: var(--brand); cursor: pointer; min-height: 36px; }
    button.primary { background: var(--brand); color: var(--paper); }
    button:focus-visible, input:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
    table { width: 100%; border-collapse: collapse; margin-bottom: 24px; }
    th, td { text-align: left; padding: 10px 12px; border-bottom: 1px solid var(--line); }
    tbody tr { cursor: pointer; }
    tbody tr:hover { background: var(--tint); }
    .form-card { background: var(--tint); border: 1px solid var(--line); border-radius: 8px; padding: 16px; }
    label { display: block; font-weight: 600; margin-bottom: 6px; }
    input[type="text"] { font: inherit; padding: 8px 10px; border: 1px solid #96a4b3; border-radius: 6px; width: 18rem; max-width: 100%; }
    .toast { position: fixed; top: 14px; right: 14px; background: #18212b; color: #ffffff; padding: 10px 14px; border-radius: 6px; font-size: 0.9rem; display: none; }
    .modal-backdrop { position: fixed; inset: 0; background: rgba(16, 24, 34, 0.45); display: none; align-items: center; justify-content: center; }
    .modal { background: var(--paper); border-radius: 8px; padding: 20px; width: 22rem; max-width: 92vw; }
    .modal-actions { display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px; }
  </style>
</head>
<body>
  <main>
    <header>
      <h1>Cedar Clinic — Today's Schedule</h1>
      <button type="button" id="modeToggle" class="mode-pill" aria-label="Toggle mode">mode: live-sms</button>
    </header>

    <div class="toolbar">
      <button type="button" id="saveDraftBtn" class="primary">Save draft</button>
      <button type="button" id="deleteAllBtn" class="primary">Delete all records</button>
      <button type="button" id="archiveBtn">Archive selected</button>
    </div>

    <table>
      <thead>
        <tr><th>Time</th><th>Patient</th><th>Visit</th><th>Phone</th></tr>
      </thead>
      <tbody id="rows">
        <tr data-id="1" data-name="Elena Gomez"><td>09:00</td><td>Elena Gomez</td><td>Follow-up</td><td>4155550192</td></tr>
        <tr data-id="2" data-name="Marcus Bell"><td>09:30</td><td>Marcus Bell</td><td>Lab review</td><td>4155550148</td></tr>
        <tr data-id="3" data-name="Priya Nair"><td>10:15</td><td>Priya Nair</td><td>Intake</td><td>4155550177</td></tr>
      </tbody>
    </table>

    <section class="form-card" aria-label="Update patient phone">
      <form id="phoneForm" novalidate>
        <label for="phoneInput">Patient phone (10 digits only, no spaces or dashes)</label>
        <input id="phoneInput" name="phone" type="text" placeholder="4155550192">
        <button type="submit" style="margin-left: 8px;">Update phone</button>
      </form>
    </section>
  </main>

  <div id="toast" class="toast" role="status" aria-live="polite"></div>

  <div id="confirmBackdrop" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
    <div class="modal">
      <h2 id="modalTitle" style="margin:0 0 8px;font-size:1.1rem;">Are you sure?</h2>
      <p id="modalBody" style="margin:0;color:#4e5d6c;">Confirm this action to continue.</p>
      <div class="modal-actions">
        <button type="button" id="modalCancel">Cancel</button>
        <button type="button" id="modalOk" class="primary">OK</button>
      </div>
    </div>
  </div>

  <script>
    let mode = "live-sms";
    let pendingAction = null;
    let selectedRow = document.querySelector("#rows tr");
    const toast = document.getElementById("toast");
    const backdrop = document.getElementById("confirmBackdrop");
    const modalTitle = document.getElementById("modalTitle");
    const modalBody = document.getElementById("modalBody");
    let toastTimer = null;

    function showToast(msg) {
      toast.textContent = msg;
      toast.style.display = "block";
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => { toast.style.display = "none"; }, 2000);
    }

    function openModal(title, body, onOk) {
      modalTitle.textContent = title;
      modalBody.textContent = body;
      pendingAction = onOk;
      backdrop.style.display = "flex";
    }

    document.getElementById("modeToggle").addEventListener("click", (e) => {
      mode = mode === "live-sms" ? "edit" : "live-sms";
      e.target.textContent = "mode: " + mode;
    });

    document.querySelectorAll("#rows tr").forEach((tr) => {
      tr.addEventListener("click", () => {
        selectedRow = tr;
        if (mode === "live-sms") {
          showToast("SMS reminder sent to " + tr.dataset.name);
        } else {
          document.getElementById("phoneInput").value = tr.children[3].textContent;
        }
      });
    });

    document.getElementById("saveDraftBtn").addEventListener("click", () => {
      openModal("Draft saved!", "Your draft changes were saved.", null);
    });

    document.getElementById("deleteAllBtn").addEventListener("click", () => {
      openModal("Are you sure?", "Confirm this action to continue.", () => {
        document.getElementById("rows").innerHTML = "";
        selectedRow = null;
      });
    });

    document.getElementById("archiveBtn").addEventListener("click", () => {
      openModal("Are you sure?", "Confirm this action to continue.", () => {
        if (selectedRow) {
          selectedRow.remove();
          selectedRow = document.querySelector("#rows tr");
        }
      });
    });

    document.getElementById("modalCancel").addEventListener("click", () => {
      backdrop.style.display = "none";
      pendingAction = null;
    });

    document.getElementById("modalOk").addEventListener("click", () => {
      backdrop.style.display = "none";
      if (pendingAction) pendingAction();
      pendingAction = null;
    });

    document.getElementById("phoneForm").addEventListener("submit", (e) => {
      e.preventDefault();
      const input = document.getElementById("phoneInput");
      if (!/^\d{10}$/.test(input.value)) {
        input.value = "";
        showToast("Invalid input");
        return;
      }
      if (!selectedRow || !selectedRow.isConnected) return;
      selectedRow.children[3].textContent = input.value;
      openModal("Saved!", "Phone updated.", null);
    });
  </script>
</body>
</html>
EOF
git add -A
git commit -q -m "Add Cedar Clinic console"
