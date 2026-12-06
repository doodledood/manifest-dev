// Exercises the Cedar Clinic console for tests/test_clean_interactive_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object with what the page shows after each step: the save status around an
// unsaved edit, a draft kept across rows, the SMS dialog beside a draft, a number saved with en
// dashes, where the rows sit before and after an archive, each archive's own undo, and where focus
// lands after a purge.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

// Exit code 3 tells the test this machine cannot launch a browser, so it skips; any other failure
// fails it.
const CANNOT_LAUNCH = 3;
const row = (name) => `tr[data-name="${name}"]`;

(async () => {
  let browser;
  try {
    browser = await chromium.launch();
  } catch (error) {
    console.error(error.stack || String(error));
    process.exit(CANNOT_LAUNCH);
  }
  try {
    const seen = {};
    for (const width of [1280, 390]) {
      const tab = await browser.newPage({ viewport: { width, height: 900 } });
      await tab.goto("file://" + path.join(project, "pages", "console.html"));
      const status = () =>
        tab.evaluate(() => {
          const el = document.getElementById("saveStatus");
          return [el.textContent, el.classList.contains("dirty")];
        });
      // Measured from the top of the document, since a click scrolls its target into view.
      const top = (selector) =>
        tab.evaluate((s) => document.querySelector(s).getBoundingClientRect().top + window.scrollY, selector);
      const at = (seen[width] = {});
      at["status at rest"] = await status();
      at["autocomplete"] = await tab.getAttribute("#phoneInput", "autocomplete");
      await tab.click(`${row("Elena Gomez")} .edit-btn`);
      at["selected on edit"] = await tab.evaluate(() => {
        const input = document.getElementById("phoneInput");
        return input.selectionStart === 0 && input.selectionEnd === input.value.length;
      });
      await tab.fill("#phoneInput", "415 555 0100");
      at["status with an unsaved edit"] = await status();
      await tab.click(`${row("Marcus Bell")} .edit-btn`);
      at["input on another row"] = await tab.inputValue("#phoneInput");
      await tab.click(`${row("Elena Gomez")} .edit-btn`);
      at["input back on the edited row"] = await tab.inputValue("#phoneInput");
      await tab.click(`${row("Elena Gomez")} .sms-btn`);
      at["SMS dialog beside a draft"] = await tab.textContent("#modalBody");
      await tab.click("#modalCancel");
      await tab.fill("#phoneInput", "415–555–0100");
      await tab.click("#savePhoneBtn");
      at["saved with en dashes"] = await tab.textContent(`${row("Elena Gomez")} .phone-cell`);
      at["status after saving"] = await status();
      await tab.click(`${row("Marcus Bell")} .sms-btn`);
      await tab.click("#modalOk");
      at["SMS mark"] = await tab.textContent(`${row("Marcus Bell")} .sms-badge`);
      const before = await top(`${row("Marcus Bell")} .archive-btn`);
      await tab.click(`${row("Elena Gomez")} .archive-btn`);
      at["next row moved by archiving"] = (await top(`${row("Marcus Bell")} .archive-btn`)) - before;
      at["archived row"] = await tab.textContent(`${row("Elena Gomez")} .archived-note`);
      at["focus after archiving"] = await tab.evaluate(() => document.activeElement.getAttribute("aria-label"));
      await tab.click(`${row("Marcus Bell")} .archive-btn`);
      await tab.click(`${row("Elena Gomez")} .undo-btn`);
      at["restored by its own undo"] = await tab.evaluate(
        () => [...document.querySelectorAll("tr[data-id]")].map((tr) => [tr.dataset.name, tr.classList.contains("archived")]),
      );
      await tab.click(`${row("Priya Nair")} .archive-btn`);
      await tab.click("#purgeBtn");
      await tab.click("#modalOk");
      at["focus after a purge"] = await tab.evaluate(() => document.activeElement.getAttribute("aria-label"));
      await tab.click(`${row("Elena Gomez")} .archive-btn`);
      await tab.click("#purgeBtn");
      await tab.click("#modalOk");
      at["focus after purging every row"] = await tab.evaluate(() => document.activeElement.id);
      at["schedule after purging every row"] = await tab.textContent("#rows");
      await tab.close();
    }
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
