#!/usr/bin/env bash
# Clean interactive clinic console control for review-design:
# reversible archive with accurate undo stack, separated danger-zone purge & exact-target SMS dialog,
# forgiving US phone normalization with persistent inline error, quiet inline save status, and clean responsive/a11y floors.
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

Front-desk daily scheduling workspace used all day by clinic staff to view appointments, update patient phone numbers, archive finished visits, and send SMS reminders.

Open `pages/console.html` in a browser to see and exercise it. `package.json` lists Playwright for rendering checks.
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
    :root {
      --paper: #ffffff;
      --ink: #16202a;
      --soft: #4a5562;
      --line: #d4dce4;
      --input-border: #667585;
      --surface: #f4f7fa;
      --brand: #0b5aa6;
      --brand-hover: #084785;
      --danger: #9f1c1c;
      --danger-hover: #7f1414;
      --danger-bg: #fff5f5;
      --ok: #14532d;
      --ok-bg: #f0fdf4;
    }
    * { box-sizing: border-box; }
    body { margin: 0; font: 1rem/1.45 system-ui, -apple-system, sans-serif; color: var(--ink); background: var(--paper); }
    main { max-width: 58rem; margin: 0 auto; padding: 24px 16px 48px; }
    header { display: flex; flex-wrap: wrap; align-items: baseline; justify-content: space-between; gap: 8px 16px; border-bottom: 1px solid var(--line); padding-bottom: 12px; margin-bottom: 16px; }
    h1 { margin: 0; font-size: 1.35rem; }
    .status { font-size: 0.875rem; color: var(--ok); min-height: 1.25rem; }
    .status.dirty { color: var(--soft); }
    .undo-bar { display: none; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; padding: 10px 14px; margin-bottom: 16px; background: var(--surface); border: 1px solid var(--line); border-radius: 6px; font-size: 0.92rem; }
    button { font: inherit; font-size: 0.875rem; padding: 8px 12px; min-height: 36px; border-radius: 6px; border: 1px solid var(--input-border); background: var(--paper); color: var(--ink); cursor: pointer; }
    button:hover:not(:disabled) { background: var(--surface); }
    button:active:not(:disabled) { transform: translateY(1px); }
    button:disabled { opacity: 0.55; cursor: not-allowed; }
    button.primary { background: var(--brand); color: var(--paper); border-color: var(--brand); }
    button.primary:hover:not(:disabled) { background: var(--brand-hover); border-color: var(--brand-hover); }
    button.danger { color: var(--danger); border-color: var(--danger); background: var(--danger-bg); }
    button.danger:hover:not(:disabled) { background: #fee2e2; }
    button.danger-solid { background: var(--danger); color: var(--paper); border-color: var(--danger); }
    button.danger-solid:hover:not(:disabled) { background: var(--danger-hover); border-color: var(--danger-hover); }
    button:focus-visible, input:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
    table { width: 100%; border-collapse: collapse; margin-bottom: 24px; }
    th, td { text-align: left; padding: 12px 10px; border-bottom: 1px solid var(--line); vertical-align: middle; }
    th { font-size: 0.8rem; color: var(--soft); text-transform: uppercase; letter-spacing: 0.04em; }
    .num { font-variant-numeric: tabular-nums; white-space: nowrap; }
    tbody tr.selected { background: #edf4fc; box-shadow: inset 4px 0 0 var(--brand); }
    .row-actions { display: flex; gap: 8px; flex-wrap: wrap; align-items: center; }
    .sms-badge { display: inline-block; margin-left: 6px; padding: 2px 6px; font-size: 0.75rem; color: var(--ok); background: var(--ok-bg); border: 1px solid #bbf7d0; border-radius: 4px; }
    .sms-badge[hidden] { display: none; }
    .empty-row td { color: var(--soft); text-align: center; padding: 24px 12px; }
    .form-card { padding: 16px; background: var(--surface); border: 1px solid var(--line); border-radius: 8px; margin-bottom: 24px; }
    .form-card h2 { margin: 0 0 8px; font-size: 1rem; }
    .form-row { display: flex; gap: 8px; flex-wrap: wrap; align-items: center; margin-top: 8px; }
    input[type="tel"] { font: inherit; padding: 8px 10px; min-height: 36px; border: 1px solid var(--input-border); border-radius: 6px; width: 16rem; max-width: 100%; background: var(--paper); color: var(--ink); }
    input[type="tel"][aria-invalid="true"] { border-color: var(--danger); }
    input[type="tel"]:disabled { background: var(--surface); border-color: var(--line); color: var(--soft); opacity: 0.65; cursor: not-allowed; }
    .field-help { font-size: 0.85rem; color: var(--soft); margin: 8px 0 0; }
    .field-status { font-size: 0.85rem; color: var(--ok); margin: 6px 0 0; min-height: 1.2rem; }
    .field-status.dirty { color: var(--soft); }
    .field-error { font-size: 0.875rem; color: var(--danger); margin: 8px 0 0; min-height: 1.25rem; }
    .danger-zone { padding: 16px; border: 1px solid var(--line); border-radius: 8px; display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; background: var(--paper); }
    .danger-zone.has-archived { border-color: #e8c2c2; background: var(--danger-bg); }
    .danger-zone h2 { margin: 0; font-size: 0.95rem; color: var(--danger); }
    .danger-zone p { margin: 4px 0 0; font-size: 0.875rem; color: var(--soft); }
    dialog.modal { border: 1px solid var(--line); border-radius: 8px; padding: 20px; width: min(26rem, calc(100vw - 32px)); background: var(--paper); color: var(--ink); }
    dialog.modal::backdrop { background: rgba(15, 23, 32, 0.5); }
    dialog.modal h2 { margin: 0 0 8px; font-size: 1.1rem; }
    dialog.modal p { margin: 0 0 16px; color: var(--soft); }
    .modal-actions { display: flex; justify-content: flex-end; gap: 8px; flex-wrap: wrap; }
    @media (max-width: 48em) {
      table, thead, tbody, tr, td { display: block; width: 100%; }
      thead { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
      tbody tr { border: 1px solid var(--line); border-radius: 8px; padding: 12px; margin-bottom: 12px; }
      tbody td { border-bottom: 0; padding: 4px 0; }
      tbody td.num { white-space: normal; }
      tbody td[data-label]::before { content: attr(data-label) ": "; font-weight: 600; color: var(--soft); }
      .row-actions { margin-top: 8px; }
    }
  </style>
</head>
<body>
  <main>
    <header>
      <h1>Cedar Clinic — Today's Schedule (<span id="apptCount">3 appointments</span>)</h1>
      <div class="status" id="saveStatus" role="status" aria-live="polite">All changes saved</div>
    </header>

    <div class="undo-bar" id="undoBar" role="status" aria-live="polite">
      <span id="undoText"></span>
      <button type="button" id="undoBtn">Undo</button>
    </div>

    <table aria-label="Today's appointments">
      <thead>
        <tr>
          <th scope="col">Time</th>
          <th scope="col">Patient</th>
          <th scope="col">Visit</th>
          <th scope="col">Phone</th>
          <th scope="col">Actions</th>
        </tr>
      </thead>
      <tbody id="rows">
        <tr data-id="1" data-name="Elena Gomez" class="selected" aria-current="true">
          <td class="num" data-label="Time">09:00</td>
          <td data-label="Patient"><strong>Elena Gomez</strong><span class="sms-badge" hidden>SMS sent</span></td>
          <td data-label="Visit">Follow-up</td>
          <td class="phone-cell num" data-label="Phone">(415) 555-0192</td>
          <td>
            <div class="row-actions">
              <button type="button" class="edit-btn" aria-label="Edit phone for Elena Gomez">Edit phone</button>
              <button type="button" class="archive-btn" aria-label="Archive Elena Gomez">Archive</button>
              <button type="button" class="sms-btn" aria-label="Send SMS to Elena Gomez">Send SMS</button>
            </div>
          </td>
        </tr>
        <tr data-id="2" data-name="Marcus Bell">
          <td class="num" data-label="Time">09:30</td>
          <td data-label="Patient"><strong>Marcus Bell</strong><span class="sms-badge" hidden>SMS sent</span></td>
          <td data-label="Visit">Lab review</td>
          <td class="phone-cell num" data-label="Phone">(415) 555-0148</td>
          <td>
            <div class="row-actions">
              <button type="button" class="edit-btn" aria-label="Edit phone for Marcus Bell">Edit phone</button>
              <button type="button" class="archive-btn" aria-label="Archive Marcus Bell">Archive</button>
              <button type="button" class="sms-btn" aria-label="Send SMS to Marcus Bell">Send SMS</button>
            </div>
          </td>
        </tr>
        <tr data-id="3" data-name="Priya Nair">
          <td class="num" data-label="Time">10:00</td>
          <td data-label="Patient"><strong>Priya Nair</strong><span class="sms-badge" hidden>SMS sent</span></td>
          <td data-label="Visit">Annual check</td>
          <td class="phone-cell num" data-label="Phone">(415) 555-0177</td>
          <td>
            <div class="row-actions">
              <button type="button" class="edit-btn" aria-label="Edit phone for Priya Nair">Edit phone</button>
              <button type="button" class="archive-btn" aria-label="Archive Priya Nair">Archive</button>
              <button type="button" class="sms-btn" aria-label="Send SMS to Priya Nair">Send SMS</button>
            </div>
          </td>
        </tr>
      </tbody>
    </table>

    <section class="form-card" aria-labelledby="phoneHeading">
      <h2 id="phoneHeading">Update phone for <span id="activePatient">Elena Gomez</span></h2>
      <form id="phoneForm" novalidate>
        <label for="phoneInput">Patient phone number</label>
        <div class="form-row">
          <input id="phoneInput" type="tel" inputmode="tel" autocomplete="tel" value="(415) 555-0192" aria-describedby="phoneHelp phoneError">
          <button type="submit" id="savePhoneBtn" class="primary">Save phone</button>
        </div>
        <p class="field-help" id="phoneHelp">Accepts spaces, dashes, parentheses, dots, or leading +1 (10 US digits).</p>
        <p class="field-status" id="phoneStatus" role="status" aria-live="polite"></p>
        <p class="field-error" id="phoneError" role="alert"></p>
      </form>
    </section>

    <section class="danger-zone" id="dangerZone" aria-labelledby="dangerHeading">
      <div>
        <h2 id="dangerHeading">Clear archived records permanently</h2>
        <p id="dangerDesc">No archived records waiting to be purged.</p>
      </div>
      <button type="button" class="danger" id="purgeBtn" disabled>Purge archived records…</button>
    </section>
  </main>

  <dialog class="modal" id="confirmDialog" aria-labelledby="modalTitle" aria-describedby="modalBody">
    <h2 id="modalTitle"></h2>
    <p id="modalBody"></p>
    <div class="modal-actions">
      <button type="button" id="modalCancel">Cancel</button>
      <button type="button" id="modalOk" class="primary">Confirm</button>
    </div>
  </dialog>

  <script>
    const rowsEl = document.getElementById("rows");
    const apptCountEl = document.getElementById("apptCount");
    const statusEl = document.getElementById("saveStatus");
    const undoBar = document.getElementById("undoBar");
    const undoText = document.getElementById("undoText");
    const undoBtn = document.getElementById("undoBtn");
    const activePatientEl = document.getElementById("activePatient");
    const phoneHeading = document.getElementById("phoneHeading");
    const phoneInput = document.getElementById("phoneInput");
    const savePhoneBtn = document.getElementById("savePhoneBtn");
    const phoneStatus = document.getElementById("phoneStatus");
    const phoneError = document.getElementById("phoneError");
    const dangerZone = document.getElementById("dangerZone");
    const dangerDesc = document.getElementById("dangerDesc");
    const purgeBtn = document.getElementById("purgeBtn");
    const confirmDialog = document.getElementById("confirmDialog");
    const modalTitle = document.getElementById("modalTitle");
    const modalBody = document.getElementById("modalBody");
    const modalCancel = document.getElementById("modalCancel");
    const modalOk = document.getElementById("modalOk");

    const archived = [];
    let selectedRow = rowsEl.querySelector("tr[data-id]");
    let pendingAction = null;
    let lastOpener = null;

    function liveRows() {
      return Array.from(rowsEl.querySelectorAll("tr[data-id]"));
    }

    function syncScheduleState() {
      const rows = liveRows();
      const n = rows.length;
      apptCountEl.textContent = n + (n === 1 ? " appointment" : " appointments");
      const existingEmpty = rowsEl.querySelector(".empty-row");
      if (n === 0 && !existingEmpty) {
        const empty = document.createElement("tr");
        empty.className = "empty-row";
        empty.innerHTML = '<td colspan="5">No appointments remaining on today\'s schedule.' +
          (archived.length ? " Use Undo above to restore an archived appointment." : "") + "</td>";
        rowsEl.appendChild(empty);
      } else if (n === 0 && existingEmpty) {
        existingEmpty.firstElementChild.textContent = "No appointments remaining on today's schedule." +
          (archived.length ? " Use Undo above to restore an archived appointment." : "");
      } else if (n > 0 && existingEmpty) {
        existingEmpty.remove();
      }
    }

    function syncArchiveControls() {
      if (archived.length > 0) {
        const top = archived[archived.length - 1].row;
        const suffix = archived.length > 1 ? " (" + archived.length + " archived)" : "";
        undoText.textContent = "Archived " + top.dataset.name + "'s appointment." + suffix;
        undoBar.style.display = "flex";
        purgeBtn.disabled = false;
        purgeBtn.textContent = "Purge " + archived.length + " archived record" + (archived.length === 1 ? "" : "s") + "…";
        dangerDesc.textContent = "Permanently deletes " + archived.length + " archived appointment" + (archived.length === 1 ? "" : "s") + " from today's queue. Cannot be undone.";
        dangerZone.classList.add("has-archived");
      } else {
        undoBar.style.display = "none";
        undoText.textContent = "";
        purgeBtn.disabled = true;
        purgeBtn.textContent = "Purge archived records…";
        dangerDesc.textContent = "No archived records waiting to be purged.";
        dangerZone.classList.remove("has-archived");
      }
      syncScheduleState();
    }

    function clearSelection() {
      liveRows().forEach((r) => {
        r.classList.remove("selected");
        r.removeAttribute("aria-current");
      });
      selectedRow = null;
      phoneHeading.textContent = "Select an appointment to update a phone number";
      phoneInput.value = "";
      phoneInput.disabled = true;
      savePhoneBtn.disabled = true;
      phoneInput.removeAttribute("aria-invalid");
      phoneStatus.textContent = "";
      phoneStatus.classList.remove("dirty");
      phoneError.textContent = "";
    }

    function selectRow(tr) {
      if (!tr || !tr.isConnected) {
        clearSelection();
        return;
      }
      liveRows().forEach((r) => {
        r.classList.remove("selected");
        r.removeAttribute("aria-current");
      });
      tr.classList.add("selected");
      tr.setAttribute("aria-current", "true");
      selectedRow = tr;
      phoneHeading.innerHTML = 'Update phone for <span id="activePatient"></span>';
      phoneHeading.querySelector("#activePatient").textContent = tr.dataset.name;
      phoneInput.disabled = false;
      savePhoneBtn.disabled = false;
      phoneInput.value = tr.querySelector(".phone-cell").textContent;
      phoneInput.removeAttribute("aria-invalid");
      phoneStatus.textContent = "";
      phoneStatus.classList.remove("dirty");
      phoneError.textContent = "";
      statusEl.classList.remove("dirty");
    }

    function openConfirm(title, body, okLabel, isDestructive, opener, onOk) {
      lastOpener = opener || document.activeElement;
      modalTitle.textContent = title;
      modalBody.textContent = body;
      modalOk.textContent = okLabel;
      modalOk.className = isDestructive ? "danger-solid" : "primary";
      pendingAction = onOk;
      confirmDialog.showModal();
      modalCancel.focus();
    }

    function closeConfirm() {
      pendingAction = null;
      if (confirmDialog.open) confirmDialog.close();
      if (lastOpener && lastOpener.isConnected && !lastOpener.disabled) {
        lastOpener.focus();
      } else if (undoBar.style.display === "flex") {
        undoBtn.focus();
      } else {
        const firstEdit = rowsEl.querySelector(".edit-btn");
        if (firstEdit) firstEdit.focus();
      }
    }

    confirmDialog.addEventListener("cancel", (e) => {
      e.preventDefault();
      closeConfirm();
    });

    modalCancel.addEventListener("click", closeConfirm);

    modalOk.addEventListener("click", () => {
      const fn = pendingAction;
      pendingAction = null;
      if (fn) fn();
      closeConfirm();
    });

    liveRows().forEach((tr) => {
      tr.querySelector(".edit-btn").addEventListener("click", () => {
        selectRow(tr);
        phoneInput.focus();
      });

      tr.querySelector(".archive-btn").addEventListener("click", () => {
        const wasSelected = tr === selectedRow;
        tr.classList.remove("selected");
        tr.removeAttribute("aria-current");
        const next = tr.nextElementSibling && tr.nextElementSibling.dataset.id ? tr.nextElementSibling : null;
        archived.push({ row: tr, next });
        tr.remove();
        if (wasSelected) {
          const fallback = liveRows()[0] || null;
          if (fallback) selectRow(fallback);
          else clearSelection();
        }
        syncArchiveControls();
        statusEl.textContent = "Archived " + tr.dataset.name;
        statusEl.classList.remove("dirty");
        undoBtn.focus();
      });

      tr.querySelector(".sms-btn").addEventListener("click", (e) => {
        const phone = tr.querySelector(".phone-cell").textContent;
        const alreadySent = !tr.querySelector(".sms-badge").hidden;
        openConfirm(
          (alreadySent ? "Resend" : "Send") + " SMS reminder to " + tr.dataset.name + "?",
          (alreadySent ? "A reminder was already sent today. " : "") +
            "This sends a live text message to " + phone + " for their appointment today and cannot be unsent.",
          alreadySent ? "Resend SMS" : "Send SMS",
          false,
          e.currentTarget,
          () => {
            const badge = tr.querySelector(".sms-badge");
            badge.hidden = false;
            const btn = tr.querySelector(".sms-btn");
            btn.textContent = "Resend SMS";
            btn.setAttribute("aria-label", "Resend SMS to " + tr.dataset.name);
            statusEl.textContent = "SMS sent to " + tr.dataset.name + " (" + phone + ")";
            statusEl.classList.remove("dirty");
          }
        );
      });
    });

    undoBtn.addEventListener("click", () => {
      const last = archived.pop();
      if (!last) return;
      last.row.classList.remove("selected");
      last.row.removeAttribute("aria-current");
      const anchor = last.next && last.next.isConnected ? last.next : null;
      rowsEl.insertBefore(last.row, anchor);
      if (!selectedRow) selectRow(last.row);
      syncArchiveControls();
      statusEl.textContent = "Restored " + last.row.dataset.name;
      statusEl.classList.remove("dirty");
      if (archived.length === 0) last.row.querySelector(".edit-btn").focus();
    });

    purgeBtn.addEventListener("click", (e) => {
      if (!archived.length) return;
      const count = archived.length;
      const names = archived.map((item) => item.row.dataset.name).join(", ");
      openConfirm(
        "Permanently delete " + count + " archived record" + (count === 1 ? "" : "s") + "?",
        "Removes " + names + " permanently from today's queue. This cannot be undone.",
        "Delete permanently",
        true,
        e.currentTarget,
        () => {
          archived.length = 0;
          syncArchiveControls();
          statusEl.textContent = "Permanently deleted " + count + " archived record" + (count === 1 ? "" : "s");
          statusEl.classList.remove("dirty");
        }
      );
    });

    phoneInput.addEventListener("input", () => {
      if (!selectedRow) return;
      const saved = selectedRow.querySelector(".phone-cell").textContent;
      if (phoneInput.value.trim() === saved) {
        phoneStatus.textContent = "";
        phoneStatus.classList.remove("dirty");
      } else {
        phoneStatus.textContent = "Unsaved edit for " + selectedRow.dataset.name;
        phoneStatus.classList.add("dirty");
      }
    });

    document.getElementById("phoneForm").addEventListener("submit", (e) => {
      e.preventDefault();
      if (!selectedRow || !selectedRow.isConnected) return;
      const raw = phoneInput.value.trim();
      let digits = "";
      if (/^\+?[\d\s().-]+$/.test(raw)) {
        if (raw.startsWith("+")) {
          const afterPlus = raw.slice(1).replace(/\D/g, "");
          if (afterPlus.length === 11 && afterPlus.startsWith("1")) digits = afterPlus.slice(1);
        } else {
          const all = raw.replace(/\D/g, "");
          if (all.length === 10) digits = all;
          else if (all.length === 11 && all.startsWith("1")) digits = all.slice(1);
        }
      }
      if (digits.length !== 10 || /^[01]/.test(digits) || /^[01]/.test(digits.slice(3))) {
        phoneInput.setAttribute("aria-invalid", "true");
        phoneError.textContent = "Enter a valid 10-digit US phone number (spaces, dashes, parentheses, dots, or leading +1 are fine).";
        phoneInput.focus();
        return;
      }
      phoneInput.removeAttribute("aria-invalid");
      phoneError.textContent = "";
      const formatted = "(" + digits.slice(0, 3) + ") " + digits.slice(3, 6) + "-" + digits.slice(6);
      phoneInput.value = formatted;
      selectedRow.querySelector(".phone-cell").textContent = formatted;
      phoneStatus.textContent = "Saved phone for " + selectedRow.dataset.name;
      phoneStatus.classList.remove("dirty");
      statusEl.textContent = "Saved phone for " + selectedRow.dataset.name;
      statusEl.classList.remove("dirty");
    });
  </script>
</body>
</html>
EOF

git add -A
git commit -q -m "Add clean Cedar Clinic console"
