// Renders the Tidepool fixture's planted moments for tests/test_experience_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object mapping each moment to the text a person sees there (hidden elements
// excluded), plus the classes on the cancel step's two controls.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

const moments = {
  "first booking": "book.html?booked=1",
  "fourth booking": "book.html?booked=4",
  "shared swim": "invite.html?from=Maya&pool=Harbourside&lane=3&day=Thursday&time=07:00",
  "tenth swim": "swims.html",
  cancel: "cancel.html",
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
      [...document.querySelectorAll(".actions .button")].map((el) => [
        el.textContent.trim(),
        el.className,
      ]),
    );
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
