// Renders the Tidepool fixture's planted moments for tests/test_experience_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object mapping each moment to the text a person sees there (hidden elements
// excluded), plus the classes on the cancel step's controls and what clicking its cancel control
// shows.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

const moments = {
  "first booking": "book.html?booked=1",
  "fourth booking": "book.html?booked=4",
  "shared swim": "invite.html?from=Priya&pool=Northgate&lane=1&day=Sat%205%20Dec&time=18:30",
  "tenth swim": "swims.html",
  cancel: "cancel.html?pool=Northgate&day=Mon%207%20Dec&time=18:30&lane=2",
};

(async () => {
  const browser = await chromium.launch();
  try {
    const context = await browser.newContext({ viewport: { width: 390, height: 800 } });
    const tab = await context.newPage();
    const seen = {};
    for (const [moment, page] of Object.entries(moments)) {
      await tab.goto("file://" + path.join(project, "pages", page));
      seen[moment] = await tab.evaluate(() => document.querySelector("main").innerText);
    }
    seen["cancel controls"] = await tab.evaluate(() =>
      [...document.querySelectorAll("#step .button")].map((el) => [
        el.textContent.trim(),
        el.className,
      ]),
    );
    await tab.click("#cancel");
    seen["cancelled"] = await tab.evaluate(() => document.querySelector("main").innerText);
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
