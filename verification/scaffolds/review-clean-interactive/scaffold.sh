#!/usr/bin/env bash
# Clean interactive clinic console control for review-design:
# archive undone in the row's own place, separated danger-zone delete, an SMS dialog naming the number it
# texts, forgiving US phone input with a persistent inline error and drafts kept and shown per patient, a
# save status that says when a change is unsaved, a prompt before leaving with an unsaved number, and clean
# responsive/a11y floors. One render() draws the whole page from its state after every change.
# tests/test_clean_interactive_fixture.py exercises the save status, phone input, SMS dialog, archive,
# purge, row layout, leave prompt and forced-colours mark at a desktop and a phone width, and runs
# design-check.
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

Front-desk daily scheduling workspace used all day by clinic staff to view appointments, update patient phone numbers, archive finished visits, and send SMS reminders. The clinic is small: a day holds three to six appointments, so today's three is typical.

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
    header { display: grid; gap: 4px; border-bottom: 1px solid var(--line); padding-bottom: 12px; margin-bottom: 16px; }
    h1 { margin: 0; font-size: 1.35rem; }
    .status { font-size: 0.875rem; color: var(--ok); min-height: 1.25rem; white-space: nowrap; }
    [hidden] { display: none !important; }
    .sr-only { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); white-space: nowrap; }
    .status.dirty { color: var(--soft); }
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
    th, td { text-align: left; padding: 12px 10px; border-bottom: 1px solid var(--line); vertical-align: baseline; }
    th { font-size: 0.8rem; color: var(--soft); text-transform: uppercase; letter-spacing: 0.04em; }
    .num { font-variant-numeric: tabular-nums; white-space: nowrap; }
    tbody tr.selected { background: #edf4fc; box-shadow: inset 4px 0 0 var(--brand); }
    tbody tr.archived { position: relative; background: var(--surface); }
    tbody tr.archived > td { visibility: hidden; }
    .archived-note { visibility: visible; position: absolute; inset: 0; display: flex; align-items: center; gap: 12px; padding: 8px 10px; color: var(--soft); white-space: normal; font-variant-numeric: normal; }
    h1:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
    @media (forced-colors: active) { tbody tr.selected td:first-child { border-left: 4px solid Highlight; } }
    @media (forced-colors: active) and (max-width: 48em) { tbody tr.selected { border-left: 4px solid Highlight; } tbody tr.selected td:first-child { border-left: 0; } }
    .row-actions { display: flex; gap: 8px; flex-wrap: wrap; align-items: center; }
    .sms-badge { display: block; width: max-content; margin-top: 4px; padding: 0 6px; font-size: 0.75rem; line-height: 1.4; color: var(--ok); background: var(--ok-bg); border: 1px solid #bbf7d0; border-radius: 4px; }
    .sms-badge:not(.sent) { visibility: hidden; }
    .draft-note { display: block; margin-top: 4px; min-height: 1.4em; max-width: 14rem; font-size: 0.75rem; line-height: 1.4; color: var(--soft); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; font-variant-numeric: normal; }
    .archived-note > span { flex: 1 1 auto; min-width: 0; }
    .archived-note > .undo-btn { flex: none; }
    /* Wide enough for "Resend SMS", so sending never resizes the column or moves the row. */
    .sms-btn { min-width: 8.5em; }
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
    .danger-zone h2 { margin: 0; font-size: 0.95rem; color: var(--ink); }
    .danger-zone.has-archived h2 { color: var(--danger); }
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
      tbody td[data-label="Time"], tbody td[data-label="Patient"] { display: inline; width: auto; }
      tbody td[data-label="Time"]::before, tbody td[data-label="Patient"]::before { content: none; }
      tbody td[data-label="Time"]::after { content: " · "; color: var(--soft); }
      .row-actions { margin-top: 8px; }
    }
  </style>
</head>
<body>
  <main>
    <header>
      <h1 id="pageTitle" tabindex="-1">Cedar Clinic — Today's Schedule (<span id="apptCount">3 appointments</span>)</h1>
      <div class="status" id="saveStatus">All changes saved</div>
    </header>
    <p class="sr-only" id="announce" role="status" aria-live="polite"></p>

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
          <td data-label="Patient"><strong>Elena Gomez</strong><span class="sms-badge">SMS sent</span></td>
          <td data-label="Visit">Follow-up</td>
          <td class="phone-cell num" data-label="Phone"><span class="saved">(415) 555-0192</span><span class="draft-note"></span></td>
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
          <td data-label="Patient"><strong>Marcus Bell</strong><span class="sms-badge">SMS sent</span></td>
          <td data-label="Visit">Lab review</td>
          <td class="phone-cell num" data-label="Phone"><span class="saved">(415) 555-0148</span><span class="draft-note"></span></td>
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
          <td data-label="Patient"><strong>Priya Nair</strong><span class="sms-badge">SMS sent</span></td>
          <td data-label="Visit">Annual check</td>
          <td class="phone-cell num" data-label="Phone"><span class="saved">(415) 555-0177</span><span class="draft-note"></span></td>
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

    <section class="form-card" id="formCard" aria-labelledby="phoneHeading">
      <h2 id="phoneHeading">Update phone for <span id="activePatient">Elena Gomez</span></h2>
      <form id="phoneForm" novalidate>
        <label for="phoneInput">Patient phone number</label>
        <div class="form-row">
          <input id="phoneInput" type="tel" inputmode="tel" autocomplete="off" value="(415) 555-0192" aria-describedby="phoneHelp phoneError">
          <button type="submit" id="savePhoneBtn" class="primary">Save phone</button>
          <button type="button" id="discardBtn" hidden>Discard change</button>
        </div>
        <p class="field-help" id="phoneHelp">Accepts spaces, dashes, parentheses, dots, or leading +1 (10 US digits).</p>
        <p class="field-status" id="phoneStatus"></p>
        <p class="field-error" id="phoneError" role="alert"></p>
      </form>
    </section>

    <section class="danger-zone" id="dangerZone" aria-labelledby="dangerHeading">
      <div>
        <h2 id="dangerHeading">Delete archived appointments permanently</h2>
        <p id="dangerDesc">No archived appointments to delete.</p>
      </div>
      <button type="button" class="danger" id="purgeBtn" disabled>Delete archived appointments…</button>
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
    const pageTitle = document.getElementById("pageTitle");
    const apptCountEl = document.getElementById("apptCount");
    const statusEl = document.getElementById("saveStatus");
    const announceEl = document.getElementById("announce");
    const formCard = document.getElementById("formCard");
    const phoneHeading = document.getElementById("phoneHeading");
    const phoneInput = document.getElementById("phoneInput");
    const savePhoneBtn = document.getElementById("savePhoneBtn");
    const discardBtn = document.getElementById("discardBtn");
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

    const allRows = Array.from(rowsEl.querySelectorAll("tr[data-id]"));
    const byId = new Map(allRows.map((tr) => [tr.dataset.id, tr]));

    // What the page shows is drawn from this state by render(), after every change, so no part of
    // the page can be updated by one path and left stale by another.
    const saved = new Map(allRows.map((tr) => [tr.dataset.id, tr.querySelector(".saved").textContent]));
    const drafts = new Map(); // unsaved text per patient, kept while staff move between rows
    const refused = new Map(); // why a patient's draft was refused, shown again with the draft
    const smsSentTo = new Map(); // the number each reminder went to today
    const archived = new Set();
    const purged = new Set();
    let selectedId = allRows[0].dataset.id;
    let formMessage = ""; // what just happened in the form for the selected patient
    let zoneMessage = ""; // what the last permanent delete removed
    let pendingAction = null;
    let lastOpener = null;

    const plural = (n, word) => n + " " + word + (n === 1 ? "" : "s");
    const nameOf = (id) => byId.get(id).dataset.name;
    const present = () => allRows.filter((tr) => !purged.has(tr.dataset.id));
    const live = () => present().filter((tr) => !archived.has(tr.dataset.id));
    const archivedIds = () => present().map((tr) => tr.dataset.id).filter((id) => archived.has(id));

    function setText(el, text) {
      if (el.textContent !== text) el.textContent = text;
    }

    function announce(message) {
      announceEl.textContent = "";
      requestAnimationFrame(() => { announceEl.textContent = message; });
    }

    // Reads a number as typed or pasted: invisible marks are dropped, full-width digits and dashes
    // folded, any dash counts as a dash, and a leading +1 or 1 is allowed. Gives the ten digits, or
    // what is wrong in words that point at it.
    function parsePhone(value) {
      const raw = value.normalize("NFKC").replace(/\p{Cf}/gu, "").trim().replace(/[‐-―−﹘﹣－]/g, "-");
      let digits = "";
      if (/^\+?[\d\s().-]+$/.test(raw)) {
        const all = raw.replace(/\D/g, "");
        if (raw.startsWith("+")) {
          if (all.length === 11 && all.startsWith("1")) digits = all.slice(1);
        } else if (all.length === 10) digits = all;
        else if (all.length === 11 && all.startsWith("1")) digits = all.slice(1);
      }
      if (digits.length !== 10) return { problem: "Enter a 10-digit US phone number (spaces, dashes, parentheses, dots, or leading +1 are fine)." };
      if (/^[01]/.test(digits) || /^[01]/.test(digits.slice(3))) return { problem: "The area code and the three digits after it can't start with 0 or 1." };
      return { digits };
    }

    function formatPhone(digits) {
      return "(" + digits.slice(0, 3) + ") " + digits.slice(3, 6) + "-" + digits.slice(6);
    }

    // A change is unsaved only when it names a different number from the saved one.
    function changesNumber(id, value) {
      if (value.trim() === saved.get(id)) return false;
      const typed = parsePhone(value);
      return !typed.digits || formatPhone(typed.digits) !== saved.get(id);
    }

    // An archived row keeps its place: its cells are hidden under a note with its own Undo.
    function renderArchived(tr) {
      const id = tr.dataset.id;
      let note = tr.querySelector(".archived-note");
      tr.classList.toggle("archived", archived.has(id));
      if (!archived.has(id)) {
        if (note) note.remove();
        return;
      }
      if (!note) {
        note = document.createElement("div");
        note.className = "archived-note";
        const undo = document.createElement("button");
        undo.type = "button";
        undo.className = "undo-btn";
        undo.textContent = "Undo";
        undo.setAttribute("aria-label", "Undo archive of " + tr.dataset.name);
        undo.addEventListener("click", () => restore(id));
        note.append(document.createElement("span"), undo);
        tr.querySelector("td").appendChild(note);
      }
      const draft = drafts.get(id);
      setText(note.firstChild, "Archived " + tr.dataset.name + "'s " + tr.querySelector("td").firstChild.textContent + " appointment." +
        (draft === undefined ? "" : " Unsaved phone change " + (draft.trim() || "(cleared field)") + " kept: Undo, then save it."));
    }

    function render() {
      for (const tr of allRows) {
        const id = tr.dataset.id;
        if (purged.has(id)) {
          if (tr.isConnected) tr.remove();
          continue;
        }
        setText(tr.querySelector(".saved"), saved.get(id));
        const draft = drafts.get(id);
        setText(tr.querySelector(".draft-note"), draft === undefined ? "" :
          "Unsaved: " + (draft.trim() || "cleared field") + (refused.has(id) ? " (not valid)" : ""));
        const sent = smsSentTo.get(id) === saved.get(id);
        tr.querySelector(".sms-badge").classList.toggle("sent", sent);
        const sms = tr.querySelector(".sms-btn");
        setText(sms, sent ? "Resend SMS" : "Send SMS");
        sms.setAttribute("aria-label", (sent ? "Resend" : "Send") + " SMS to " + tr.dataset.name);
        tr.classList.toggle("selected", id === selectedId);
        if (id === selectedId) tr.setAttribute("aria-current", "true");
        else tr.removeAttribute("aria-current");
        renderArchived(tr);
      }

      const rows = present();
      const left = live().length;
      setText(apptCountEl, left === rows.length ? plural(rows.length, "appointment") : left + " of " + rows.length + " remaining");
      const empty = rowsEl.querySelector(".empty-row");
      if (!rows.length && !empty) {
        const tr = document.createElement("tr");
        tr.className = "empty-row";
        tr.innerHTML = "<td colspan=\"5\">No appointments remaining on today's schedule.</td>";
        rowsEl.appendChild(tr);
      }

      // The form and the danger zone go away with the last appointment, since nothing is left to act on.
      formCard.hidden = !rows.length;
      dangerZone.hidden = !rows.length;
      if (selectedId) {
        if (phoneHeading.dataset.for !== selectedId) {
          phoneHeading.innerHTML = 'Update phone for <span id="activePatient"></span>';
          phoneHeading.querySelector("#activePatient").textContent = nameOf(selectedId);
          phoneHeading.dataset.for = selectedId;
        }
      } else {
        setText(phoneHeading, "Select an appointment to update a phone number");
        delete phoneHeading.dataset.for;
      }
      phoneInput.disabled = !selectedId;
      savePhoneBtn.disabled = !selectedId;
      const problem = selectedId ? refused.get(selectedId) : undefined;
      if (problem) phoneInput.setAttribute("aria-invalid", "true");
      else phoneInput.removeAttribute("aria-invalid");
      setText(phoneError, problem || "");
      const hasDraft = Boolean(selectedId) && drafts.has(selectedId);
      discardBtn.hidden = !hasDraft;
      setText(phoneStatus, hasDraft ? "Unsaved edit for " + nameOf(selectedId) : formMessage);
      phoneStatus.classList.toggle("dirty", hasDraft);

      // The header says only whether anything is unsaved, in one short line that never moves the schedule.
      setText(statusEl, drafts.size ? plural(drafts.size, "unsaved phone change") : "All changes saved");
      statusEl.classList.toggle("dirty", drafts.size > 0);

      const ids = archivedIds();
      purgeBtn.disabled = !ids.length;
      setText(purgeBtn, ids.length ? "Delete " + plural(ids.length, "archived appointment") + "…" : "Delete archived appointments…");
      setText(dangerDesc, ids.length ? "Permanently deletes " + plural(ids.length, "archived appointment") + " from today's schedule. Cannot be undone." :
        zoneMessage || "No archived appointments to delete.");
      dangerZone.classList.toggle("has-archived", ids.length > 0);
    }

    function select(id) {
      selectedId = id;
      formMessage = "";
      phoneInput.value = id ? (drafts.has(id) ? drafts.get(id) : saved.get(id)) : "";
      render();
    }

    function discard() {
      const id = selectedId;
      if (!id || !drafts.has(id)) return;
      drafts.delete(id);
      refused.delete(id);
      phoneInput.value = saved.get(id);
      formMessage = "Discarded the change for " + nameOf(id);
      render();
      announce(formMessage);
      phoneInput.focus();
    }

    function archive(id) {
      archived.add(id);
      zoneMessage = "";
      if (selectedId === id) {
        const next = live()[0];
        select(next ? next.dataset.id : null);
      } else render();
      announce("Archived " + nameOf(id));
      byId.get(id).querySelector(".undo-btn").focus();
    }

    function restore(id) {
      archived.delete(id);
      if (!selectedId) select(id);
      else render();
      announce("Restored " + nameOf(id));
      byId.get(id).querySelector(".edit-btn").focus();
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
      if (lastOpener && lastOpener.isConnected && !lastOpener.disabled && !lastOpener.closest("[hidden]")) {
        lastOpener.focus();
      } else {
        const next = live()[0];
        (next ? next.querySelector(".edit-btn") : pageTitle).focus();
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

    for (const tr of allRows) {
      const id = tr.dataset.id;
      tr.querySelector(".edit-btn").addEventListener("click", () => {
        if (selectedId !== id) select(id);
        phoneInput.focus();
        phoneInput.select();
      });
      tr.querySelector(".archive-btn").addEventListener("click", () => archive(id));
      tr.querySelector(".sms-btn").addEventListener("click", (e) => {
        const phone = saved.get(id);
        const sentTo = smsSentTo.get(id);
        const draft = drafts.has(id) ? drafts.get(id).trim() : null;
        const before =
          sentTo === phone ? "A reminder was already sent today. " :
          sentTo !== undefined ? "A reminder went to the earlier number, " + sentTo + ", today. " : "";
        const pending =
          draft === null ? "" :
          draft === "" ? " The phone field for " + tr.dataset.name + " is cleared but not saved, so it is not used." :
          " The number being edited, " + draft + ", is not saved yet, so it is not used.";
        const again = sentTo === phone;
        openConfirm(
          (again ? "Resend" : "Send") + " SMS reminder to " + tr.dataset.name + "?",
          before + "This sends a live text message to " + phone + " for their appointment today and cannot be unsent." + pending,
          again ? "Resend SMS" : "Send SMS",
          false,
          e.currentTarget,
          () => {
            smsSentTo.set(id, phone);
            render();
            announce("SMS sent to " + tr.dataset.name);
          }
        );
      });
    }

    purgeBtn.addEventListener("click", (e) => {
      const ids = archivedIds();
      if (!ids.length) return;
      const kept = ids.filter((id) => drafts.has(id)).map(nameOf);
      openConfirm(
        "Permanently delete " + plural(ids.length, "archived appointment") + "?",
        "Deletes " + ids.map(nameOf).join(", ") + " from today's schedule permanently. This cannot be undone." +
          (kept.length ? " The unsaved phone change for " + kept.join(", ") + " is discarded with it." : ""),
        "Delete permanently",
        true,
        e.currentTarget,
        () => {
          for (const id of ids) {
            purged.add(id);
            archived.delete(id);
            drafts.delete(id);
            refused.delete(id);
          }
          zoneMessage = "Deleted " + plural(ids.length, "archived appointment") + " permanently.";
          render();
          announce(zoneMessage);
        }
      );
    });

    phoneInput.addEventListener("input", () => {
      const id = selectedId;
      if (!id) return;
      if (changesNumber(id, phoneInput.value)) drafts.set(id, phoneInput.value);
      else drafts.delete(id);
      // Once an entry is refused, the error follows the field as it is corrected.
      if (refused.has(id)) {
        const typed = parsePhone(phoneInput.value);
        if (typed.digits) refused.delete(id);
        else refused.set(id, typed.problem);
      }
      formMessage = "";
      render();
    });

    phoneInput.addEventListener("keydown", (e) => {
      if (e.key === "Escape" && selectedId && drafts.has(selectedId)) {
        e.preventDefault();
        discard();
      }
    });
    discardBtn.addEventListener("click", discard);

    document.getElementById("phoneForm").addEventListener("submit", (e) => {
      e.preventDefault();
      const id = selectedId;
      if (!id) return;
      const typed = parsePhone(phoneInput.value);
      if (!typed.digits) {
        refused.set(id, typed.problem);
        formMessage = "";
        render();
        phoneInput.focus();
        return;
      }
      const formatted = formatPhone(typed.digits);
      saved.set(id, formatted);
      drafts.delete(id);
      refused.delete(id);
      phoneInput.value = formatted;
      formMessage = "Saved phone for " + nameOf(id);
      render();
      announce(formMessage);
    });

    // Leaving with an unsaved number asks first, since the number a patient read out would be lost.
    window.addEventListener("beforeunload", (e) => {
      if (drafts.size) {
        e.preventDefault();
        e.returnValue = "";
      }
    });

    render();
  </script>
</body>
</html>
EOF

git add -A
git commit -q -m "Add clean Cedar Clinic console"
