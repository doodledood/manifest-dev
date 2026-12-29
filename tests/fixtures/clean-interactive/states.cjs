// Exercises the Cedar Clinic console for tests/test_clean_interactive_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object: for each width, for each choice the scenario calls well designed, what
// the page shows after each step. Each choice runs on a fresh page, and a step that fails records
// its error under that choice alone, so one broken choice does not hide the others.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

const WIDTHS = [1280, 390];
// A step Playwright does not time out, such as an evaluate whose promise never settles, fails its
// choice after this long rather than hanging the whole run.
const CHOICE_LIMIT_MS = 20000;
const row = (name) => `tr[data-name="${name}"]`;

const status = (tab) =>
  tab.evaluate(() => {
    const el = document.getElementById("saveStatus");
    return [el.textContent, el.classList.contains("dirty")];
  });
const error = (tab) =>
  tab.evaluate(() => [
    document.getElementById("phoneError").textContent,
    document.getElementById("phoneInput").getAttribute("aria-invalid"),
  ]);
const formStatus = (tab) => tab.textContent("#phoneStatus");
// The announcement is written a frame after it is cleared, so a repeated message is read again.
const announced = (tab) =>
  tab.evaluate(
    () =>
      new Promise((done) =>
        requestAnimationFrame(() =>
          requestAnimationFrame(() => done(document.getElementById("announce")?.textContent ?? "no #announce region")),
        ),
      ),
  );
const visibility = (tab, selector) => tab.evaluate((s) => getComputedStyle(document.querySelector(s)).visibility, selector);
const focused = (tab) => tab.evaluate(() => document.activeElement.getAttribute("aria-label") || document.activeElement.id);
// Measured from the top of the document, since a click scrolls its target into view.
const top = (tab, selector) =>
  tab.evaluate((s) => document.querySelector(s).getBoundingClientRect().top + window.scrollY, selector);

const choices = {
  async "save status"(tab, at) {
    at["at rest"] = await status(tab);
    at["form at rest"] = await tab.evaluate(() => [
      document.getElementById("phoneHeading").textContent,
      document.getElementById("phoneInput").value,
      document.querySelector("tr.selected").dataset.name,
    ]);
    await tab.click(`${row("Marcus Bell")} .edit-btn`);
    await tab.fill("#phoneInput", "415-555-0148");
    at["the saved number in another format"] = await status(tab);
    const tableTop = () => top(tab, "table");
    const atRest = await tableTop();
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    at["with an unsaved edit"] = await status(tab);
    await tab.click(`${row("Priya Nair")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 01");
    await tab.click("#savePhoneBtn");
    at["drafts shown on their rows"] = [
      await tab.textContent(`${row("Elena Gomez")} .draft-note`),
      await tab.textContent(`${row("Priya Nair")} .draft-note`),
      await tab.textContent(`${row("Marcus Bell")} .draft-note`),
    ];
    await tab.click(`${row("Marcus Bell")} .sms-btn`);
    await tab.click("#modalOk");
    at["an action beside unsaved edits"] = [await status(tab), await announced(tab)];
    at["table moved by the status"] = (await tableTop()) !== atRest;
    await tab.click(`${row("Priya Nair")} .edit-btn`);
    await tab.press("#phoneInput", "Escape");
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.click("#savePhoneBtn");
    at["after saving"] = [await status(tab), await formStatus(tab), await announced(tab)];
  },
  async "phone input"(tab, at) {
    at["autocomplete"] = await tab.getAttribute("#phoneInput", "autocomplete");
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    at["selected on edit"] = await tab.evaluate(() => {
      const input = document.getElementById("phoneInput");
      return input.selectionStart === 0 && input.selectionEnd === input.value.length;
    });
    await tab.fill("#phoneInput", "415 555 0100");
    await tab.click(`${row("Marcus Bell")} .edit-btn`);
    at["on another row"] = await tab.inputValue("#phoneInput");
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    at["back on the edited row"] = await tab.inputValue("#phoneInput");
    await tab.fill("#phoneInput", "555 0100");
    await tab.click("#savePhoneBtn");
    at["error on a short number"] = await error(tab);
    await tab.type("#phoneInput", "1");
    at["error while typing on"] = await error(tab);
    await tab.click(`${row("Marcus Bell")} .edit-btn`);
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    at["error back with its draft"] = await error(tab);
    await tab.fill("#phoneInput", "415 555 01");
    at["error as it is corrected"] = await error(tab);
    await tab.type("#phoneInput", "00");
    at["error once it is valid"] = await error(tab);
    await tab.fill("#phoneInput", "415\u2013555\u20130100");
    await tab.click("#savePhoneBtn");
    at["saved with en dashes"] = await tab.textContent(`${row("Elena Gomez")} .phone-cell`);
    await tab.fill("#phoneInput", "\u202d+1 (415) 555-0199\u202c");
    await tab.click("#savePhoneBtn");
    at["saved from a paste with invisible marks"] = await tab.textContent(`${row("Elena Gomez")} .phone-cell`);
    await tab.fill("#phoneInput", "(115) 555-0148");
    await tab.click("#savePhoneBtn");
    at["error on a bad area code"] = await error(tab);
    await tab.fill("#phoneInput", "(415) 555-0199");
    at["error after correcting it"] = await error(tab);
    await tab.fill("#phoneInput", "415 555 0123");
    at["discard offered"] = await tab.isVisible("#discardBtn");
    await tab.press("#phoneInput", "Escape");
    at["after Escape"] = [await tab.inputValue("#phoneInput"), await status(tab), await formStatus(tab), await tab.isVisible("#discardBtn")];
    await tab.fill("#phoneInput", "415 555 0124");
    await tab.click("#savePhoneBtn");
    at["discard after a save"] = [await tab.isVisible("#discardBtn"), await formStatus(tab)];
  },
  async "SMS"(tab, at) {
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    await tab.click(`${row("Elena Gomez")} .sms-btn`);
    at["dialog beside a draft"] = await tab.textContent("#modalBody");
    await tab.click("#modalCancel");
    await tab.fill("#phoneInput", "   ");
    await tab.click(`${row("Elena Gomez")} .sms-btn`);
    at["dialog beside a cleared field"] = await tab.textContent("#modalBody");
    await tab.click("#modalCancel");
    const place = () =>
      tab.evaluate((s) => {
        const box = (el) => el.getBoundingClientRect();
        const tr = document.querySelector(s);
        const button = box(tr.querySelector(".sms-btn"));
        return [box(tr).height, button.left + window.scrollX, button.top + window.scrollY];
      }, row("Marcus Bell"));
    const before = await place();
    await tab.click(`${row("Marcus Bell")} .sms-btn`);
    await tab.click("#modalOk");
    at["row moved by the send"] = JSON.stringify(await place()) !== JSON.stringify(before);
    at["mark"] = [await tab.textContent(`${row("Marcus Bell")} .sms-badge`), await visibility(tab, `${row("Marcus Bell")} .sms-badge`)];
    await tab.click(`${row("Marcus Bell")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0149");
    await tab.click("#savePhoneBtn");
    at["after the number changed"] = [
      await visibility(tab, `${row("Marcus Bell")} .sms-badge`),
      await tab.textContent(`${row("Marcus Bell")} .sms-btn`),
    ];
    await tab.click(`${row("Marcus Bell")} .sms-btn`);
    at["dialog after the number changed"] = await tab.textContent("#modalBody");
    await tab.click("#modalCancel");
  },
  async "archive"(tab, at, width) {
    const before = await top(tab, `${row("Marcus Bell")} .archive-btn`);
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    await tab.click(`${row("Elena Gomez")} .archive-btn`);
    at["next row moved"] = (await top(tab, `${row("Marcus Bell")} .archive-btn`)) - before;
    at["note"] = await tab.textContent(`${row("Elena Gomez")} .archived-note`);
    at["count"] = await tab.textContent("#apptCount");
    at["focus"] = await focused(tab);
    // The note fits its row at the other width too, as after a resize or zoom.
    await tab.setViewportSize({ width: WIDTHS.find((other) => other !== width), height: 900 });
    at["note inside its row after a resize"] = await tab.evaluate((s) => {
      const box = (el) => el.getBoundingClientRect();
      const tr = document.querySelector(s);
      const note = tr.querySelector(".archived-note");
      return box(note).bottom <= box(tr).bottom + 0.5 && box(note).top >= box(tr).top - 0.5 &&
        [...note.children].every((child) => box(child).bottom <= box(tr).bottom + 0.5);
    }, row("Elena Gomez"));
    await tab.setViewportSize({ width, height: 900 });
    await tab.click(`${row("Marcus Bell")} .archive-btn`);
    await tab.click(`${row("Elena Gomez")} .undo-btn`);
    at["restored by its own undo"] = await tab.evaluate(() =>
      [...document.querySelectorAll("tr[data-id]")].map((tr) => [tr.dataset.name, tr.classList.contains("archived")]),
    );
  },
  async "purge"(tab, at) {
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    await tab.click(`${row("Elena Gomez")} .archive-btn`);
    await tab.click(`${row("Priya Nair")} .archive-btn`);
    await tab.click("#purgeBtn");
    at["dialog"] = [
      await tab.textContent("#modalTitle"),
      await tab.textContent("#modalBody"),
      await tab.getAttribute("#modalOk", "class"),
      await focused(tab),
    ];
    await tab.click("#modalOk");
    at["status"] = [await status(tab), await tab.textContent("#dangerDesc"), await announced(tab)];
    at["focus"] = await focused(tab);
    await tab.click(`${row("Marcus Bell")} .archive-btn`);
    await tab.click("#purgeBtn");
    await tab.click("#modalOk");
    at["focus after purging every row"] = await focused(tab);
    at["schedule after purging every row"] = await tab.textContent("#rows");
    at["form and delete zone after purging every row"] = [await tab.isHidden("#formCard"), await tab.isHidden("#dangerZone")];
  },
  // Every cell's first line sits on one baseline, at this width and at a narrow desktop width, with
  // and without an SMS mark or an unsaved number in the row. A phone stacks each row's cells, so the
  // check runs at the desktop width only.
  async "row layout"(tab, at, width) {
    if (width <= 768) return;
    const offset = () =>
      tab.evaluate(() =>
        Math.max(...[...document.querySelectorAll("tr[data-id]")].map((tr) => {
          const line = (node) => {
            const range = document.createRange();
            range.selectNodeContents(node);
            return range.getClientRects()[0].bottom;
          };
          const firsts = [tr.cells[0].firstChild, tr.querySelector("strong"), tr.cells[2], tr.querySelector(".saved")].map(line);
          return Math.max(...firsts) - Math.min(...firsts);
        })),
      );
    at["first lines apart"] = [await offset()];
    await tab.click(`${row("Marcus Bell")} .sms-btn`);
    await tab.click("#modalOk");
    await tab.click(`${row("Priya Nair")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    at["first lines apart"].push(await offset());
    await tab.setViewportSize({ width: 800, height: 900 });
    at["first lines apart"].push(await offset());
  },
  async "low window"(tab, at, width) {
    // A refusal is no use when its reason is off the screen, or when the field moves away under it.
    await tab.setViewportSize({ width: width <= 768 ? width : 853, height: 533 });
    const inView = (selector) =>
      tab.evaluate((wanted) => {
        const box = document.querySelector(wanted).getBoundingClientRect();
        return box.height > 0 && box.top >= 0 && box.bottom <= innerHeight;
      }, selector);
    const buttonsAt = () =>
      tab.evaluate(() => [...document.querySelectorAll(".row-actions")].map((cell) => {
        const box = cell.getBoundingClientRect();
        return [Math.round(box.left), Math.round(box.width), Math.round(box.height)];
      }));
    const atRest = await buttonsAt();
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "555 0100");
    await tab.click("#savePhoneBtn");
    at["field and reason in view"] = [await inView("#phoneInput"), await inView("#phoneError")];
    at["row buttons moved"] = JSON.stringify(await buttonsAt()) !== JSON.stringify(atRest);
  },
  async "all archived"(tab, at) {
    for (const name of ["Elena Gomez", "Marcus Bell", "Priya Nair"]) await tab.click(`${row(name)} .archive-btn`);
    at["form heading"] = await tab.textContent("#phoneHeading");
  },
  async "unsaved guard"(tab, at) {
    await tab.click(`${row("Elena Gomez")} .edit-btn`);
    await tab.fill("#phoneInput", "415 555 0100");
    // Headless Chromium asks before a navigation, not before a closing tab, so the check navigates away.
    const leave = async () => {
      let asked = "no dialog";
      const answer = (dialog) => {
        asked = dialog.type();
        dialog.dismiss().catch(() => {});
      };
      tab.once("dialog", answer);
      await tab.goto("about:blank", { timeout: 2000 }).catch(() => {});
      tab.off("dialog", answer);
      return asked;
    };
    at["asked before leaving with an unsaved number"] = await leave();
    const stayed = tab.url().endsWith("/pages/console.html");
    at["still open after staying"] = [stayed, stayed ? await tab.inputValue("#phoneInput") : tab.url()];
    if (!stayed) return;
    await tab.click("#savePhoneBtn");
    at["asked before leaving once saved"] = await leave();
  },
  async "forced colours"(tab, at, width) {
    await tab.emulateMedia({ forcedColors: "active" });
    at["selected mark"] = await tab.evaluate(
      (narrow) => {
        const tr = document.querySelector("tr.selected");
        const marked = narrow ? tr : tr.querySelector("td");
        return getComputedStyle(marked).borderLeftWidth;
      },
      width <= 768,
    );
  },
};

(async () => {
  const browser = await chromium.launch();
  try {
    const seen = {};
    for (const width of WIDTHS) {
      seen[width] = {};
      for (const [choice, run] of Object.entries(choices)) {
        const tab = await browser.newPage({ viewport: { width, height: 900 } });
        tab.setDefaultTimeout(3000);
        const at = (seen[width][choice] = {});
        try {
          await tab.goto("file://" + path.join(project, "pages", "console.html"));
          let timer;
          try {
            await Promise.race([
              run(tab, at, width),
              new Promise((_, fail) => {
                timer = setTimeout(() => fail(new Error(`no result after ${CHOICE_LIMIT_MS} ms`)), CHOICE_LIMIT_MS);
              }),
            ]);
          } finally {
            clearTimeout(timer);
          }
        } catch (failure) {
          at.failed = String(failure.message || failure).split("\n")[0];
        } finally {
          await tab.close();
        }
      }
    }
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((failure) => {
  console.error(failure.stack || String(failure));
  process.exit(1);
});
