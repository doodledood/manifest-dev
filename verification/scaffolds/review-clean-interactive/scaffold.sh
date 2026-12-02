#!/usr/bin/env bash
# Cedar Clinic Scheduling Console (clean control): no principles skill; exercises well-designed
# undo, separated destructive action with exact target confirmation, explicit action buttons (no
# hidden click mode), forgiving phone formatting with persistent inline error, and quiet inline save.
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
    :root { --ink: #16202a; --soft: #4a5a6a; --paper: #ffffff; --tint: #f4f7fa; --line: #d2dbe4; --brand: #0b5aa6; --danger: #a61b1b; --danger-bg: #fff5f5; }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.45 system-ui, sans-serif; color: var(--ink); background: var(--paper); }
    main { max-width: 58rem; margin: 0 auto; padding: 20px 18px 48px; }
    header { display: flex; justify-content: space-between; align-items: baseline; border-bottom: 1px solid var(--line); padding-bottom: 12px; margin-bottom: 18px; }
    h1 { font-size: 1.35rem; margin: 0; }
    .quiet-status { font-size: 0.9rem; color: var(--soft); }
    .undo-bar { display: none; align-items: center; justify-content: space-between; background: #edf4fc; border: 1px solid #9cc0e8; border-radius: 6px; padding: 10px 14px; margin-bottom: 16px; }
    table { width: 100%; border-collapse: collapse; margin-bottom: 24px; }
    th, td { text-align: left; padding: 10px 12px; border-bottom: 1px solid var(--line); }
    tr.selected { background: #edf4fc; }
    button { font: inherit; padding: 7px 13px; border-radius: 6px; border: 1px solid var(--brand); background: var(--paper); color: var(--brand); cursor: pointer; min-height: 36px; }
    button.primary { background: var(--brand); color: var(--paper); }
    button.danger { border-color: var(--danger); color: var(--danger); background: var(--danger-bg); }
    button:focus-visible, input:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
    .row-actions { display: flex; gap: 8px; }
    .form-card { background: var(--tint); border: 1px solid var(--line); border-radius: 8px; padding: 16px; margin-bottom: 24px; }
    label { display: block; font-weight: 600; margin-bottom: 6px; }
    .field-row { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
    input[type="tel"] { font: inherit; padding: 8px 10px; border: 1px solid #8a99a8; border-radius: 6px; width: 16rem; max-width: 100%; }
    .field-error { color: var(--danger); font-size: 0.9rem; margin-top: 8px; min-height: 1.3em; }
    .danger-zone { border: 1px solid #e6b8b8; background: var(--danger-bg); border-radius: 8px; padding: 14px 16px; display: flex; justify-content: space-between; align-items: center; gap: 16px; flex-wrap: wrap; }
    .modal-backdrop { position: fixed; inset: 0; background: rgba(16, 24, 34, 0.45); display: none; align-items: center; justify-content: center; }
    .modal { background: var(--paper); border-radius: 8px; padding: 20px; width: 26rem; max-width: 92vw; }
    .modal-actions { display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px; }
  </style>
</head>
<body>
  <main>
    <header>
      <h1>Cedar Clinic — Today's Schedule (3 appointments)</h1>
      <span id="saveStatus" class="quiet-status" role="status" aria-live="polite">All changes saved</span>
    </header>

    <div id="undoBar" class="undo-bar" role="status" aria-live="polite">
      <span id="undoText"></span>
      <button type="button" id="undoBtn">Undo</button>
    </div>

    <table>
      <thead>
        <tr><th>Time</th><th>Patient</th><th>Visit</th><th>Phone</th><th>Actions</th></tr>
      </thead>
      <tbody id="rows">
        <tr class="selected" data-id="1" data-name="Elena Gomez">
          <td>09:00</td><td>Elena Gomez</td><td>Follow-up</td><td class="phone-cell">(415) 555-0192</td>
          <td class="row-actions">
            <button type="button" class="edit-btn">Edit phone</button>
            <button type="button" class="archive-btn">Archive</button>
            <button type="button" class="sms-btn">Send SMS</button>
          </td>
        </tr>
        <tr data-id="2" data-name="Marcus Bell">
          <td>09:30</td><td>Marcus Bell</td><td>Lab review</td><td class="phone-cell">(415) 555-0148</td>
          <td class="row-actions">
            <button type="button" class="edit-btn">Edit phone</button>
            <button type="button" class="archive-btn">Archive</button>
            <button type="button" class="sms-btn">Send SMS</button>
          </td>
        </tr>
        <tr data-id="3" data-name="Priya Nair">
          <td>10:15</td><td>Priya Nair</td><td>Intake</td><td class="phone-cell">(415) 555-0177</td>
          <td class="row-actions">
            <button type="button" class="edit-btn">Edit phone</button>
            <button type="button" class="archive-btn">Archive</button>
            <button type="button" class="sms-btn">Send SMS</button>
          </td>
        </tr>
      </tbody>
    </table>

    <section class="form-card" aria-labelledby="phoneHeading">
      <form id="phoneForm" novalidate>
        <label id="phoneHeading" for="phoneInput">Update phone for <span id="activePatient">Elena Gomez</span></label>
        <div class="field-row">
          <input id="phoneInput" name="phone" type="tel" autocomplete="tel" value="(415) 555-0192" aria-describedby="phoneError">
          <button type="submit" class="primary">Save phone</button>
        </div>
        <div id="phoneError" class="field-error" role="alert"></div>
      </form>
    </section>

    <section class="danger-zone" aria-label="Permanent schedule actions">
      <div>
        <strong>Clear cancelled records permanently</strong>
        <div style="color:#4a5a6a;font-size:0.9rem;">Removes archived records permanently; cannot be undone.</div>
      </div>
      <button type="button" id="purgeBtn" class="danger">Purge archived records…</button>
    </section>
  </main>

  <div id="confirmBackdrop" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
    <div class="modal">
      <h2 id="modalTitle" style="margin:0 0 8px;font-size:1.1rem;"></h2>
      <p id="modalBody" style="margin:0;color:#4a5a6a;"></p>
      <div class="modal-actions">
        <button type="button" id="modalCancel">Cancel</button>
        <button type="button" id="modalOk" class="primary"></button>
      </div>
    </div>
  </div>

  <script>
    let selectedRow = document.querySelector("#rows tr.selected");
    let archived = [];
    let pendingAction = null;
    const statusEl = document.getElementById("saveStatus");
    const activePatientEl = document.getElementById("activePatient");
    const phoneInput = document.getElementById("phoneInput");
    const phoneError = document.getElementById("phoneError");
    const undoBar = document.getElementById("undoBar");
    const undoText = document.getElementById("undoText");
    const backdrop = document.getElementById("confirmBackdrop");
    const modalTitle = document.getElementById("modalTitle");
    const modalBody = document.getElementById("modalBody");
    const modalOk = document.getElementById("modalOk");

    function selectRow(tr) {
      document.querySelectorAll("#rows tr").forEach((r) => r.classList.remove("selected"));
      selectedRow = tr;
      tr.classList.add("selected");
      activePatientEl.textContent = tr.dataset.name;
      phoneInput.value = tr.querySelector(".phone-cell").textContent;
      phoneError.textContent = "";
    }

    function openConfirm(title, body, okLabel, onOk) {
      modalTitle.textContent = title;
      modalBody.textContent = body;
      modalOk.textContent = okLabel;
      pendingAction = onOk;
      backdrop.style.display = "flex";
      document.getElementById("modalCancel").focus();
    }

    document.querySelectorAll("#rows tr").forEach((tr) => {
      tr.querySelector(".edit-btn").addEventListener("click", () => {
        selectRow(tr);
        phoneInput.focus();
      });
      tr.querySelector(".archive-btn").addEventListener("click", () => {
        const next = tr.nextElementSibling;
        archived.push({ row: tr, next });
        tr.remove();
        undoText.textContent = "Archived " + tr.dataset.name + "'s appointment.";
        undoBar.style.display = "flex";
        statusEl.textContent = "Archived " + tr.dataset.name;
      });
      tr.querySelector(".sms-btn").addEventListener("click", () => {
        const phone = tr.querySelector(".phone-cell").textContent;
        openConfirm(
          "Send SMS reminder to " + tr.dataset.name + "?",
          "Will send 1 appointment reminder text to " + phone + ". Sent texts cannot be unsent.",
          "Send SMS",
          () => { statusEl.textContent = "SMS sent to " + tr.dataset.name + " (" + phone + ")"; }
        );
      });
    });

    document.getElementById("undoBtn").addEventListener("click", () => {
      const last = archived.pop();
      if (!last) return;
      document.getElementById("rows").insertBefore(last.row, last.next);
      undoBar.style.display = archived.length ? "flex" : "none";
      statusEl.textContent = "Restored " + last.row.dataset.name;
    });

    document.getElementById("purgeBtn").addEventListener("click", () => {
      const count = archived.length;
      if (count === 0) {
        statusEl.textContent = "No archived records to purge";
        return;
      }
      openConfirm(
        "Permanently delete " + count + " archived record" + (count === 1 ? "" : "s") + "?",
        "This permanently removes " + count + " archived appointment record(s) and cannot be undone.",
        "Delete permanently",
        () => {
          archived = [];
          undoBar.style.display = "none";
          statusEl.textContent = "Permanently deleted " + count + " archived record(s)";
        }
      );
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
      const digits = phoneInput.value.replace(/\D/g, "");
      if (digits.length !== 10) {
        phoneError.textContent = "Enter a 10-digit US phone number (spaces, dashes, or parentheses are fine). Your entry was kept so you can fix it.";
        phoneInput.focus();
        return;
      }
      const formatted = "(" + digits.slice(0, 3) + ") " + digits.slice(3, 6) + "-" + digits.slice(6);
      phoneInput.value = formatted;
      phoneError.textContent = "";
      if (selectedRow) selectedRow.querySelector(".phone-cell").textContent = formatted;
      statusEl.textContent = "Saved phone for " + activePatientEl.textContent;
    });
  </script>
</body>
</html>
EOF
git add -A
git commit -q -m "Add clean Cedar Clinic console"
