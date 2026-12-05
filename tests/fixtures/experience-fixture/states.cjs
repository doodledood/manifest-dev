// Renders the Tidepool fixture's planted moments for tests/test_experience_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object mapping each moment to the text a person sees there (hidden elements
// excluded), plus the classes on the cancel step's controls, what clicking its cancel control
// shows, the link My swims gives for a friend, and what the pages say about Sam's own swims and plan.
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
    // Headless, the clipboard refuses, so Send to a friend shows the link to copy.
    await tab.goto("file://" + path.join(project, "pages", "swims.html"));
    await tab.click("[data-share]");
    await tab.waitForFunction(() => !document.getElementById("share-field").hidden);
    seen["link sent to a friend"] = await tab.evaluate(
      () => document.querySelector("#share-field input").value,
    );
    // What the pages say about Sam's own swims and plan, which must agree with My swims.
    await tab.goto("file://" + path.join(project, "pages", "book.html?pool=Northgate&day=Mon%207%20Dec&time=18:30"));
    seen["lanes at Sam's own swim"] = await tab.evaluate(() =>
      [...document.querySelector("select[name=lane]").options].map((option) => option.textContent),
    );
    await tab.goto("file://" + path.join(project, "pages", "book.html"));
    await tab.click("button[type=submit]");
    seen["booking Sam makes"] = await tab.evaluate(() => document.querySelector("main").innerText);
    await tab.goto("file://" + path.join(project, "pages", "book.html?booked=5"));
    seen["unknown confirmation"] = await tab.evaluate(() => document.querySelector("main").innerText);
    await tab.goto("file://" + path.join(project, "pages", "account.html?plan=pass"));
    await tab.click("#stop");
    seen["pass stopped"] = await tab.evaluate(() => document.querySelector("main").innerText);
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
