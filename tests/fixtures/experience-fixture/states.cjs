// Renders the Tidepool fixture's planted moments for tests/test_experience_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object mapping each moment to the text a person sees there (hidden elements
// excluded), plus the classes on the cancel step's controls, what clicking its cancel control
// shows, the link My swims gives for a friend, what the pages say about Sam's own swims and plan,
// the lanes the schedule and the booking form each offer on Sat 5 Dec, and how many primary
// buttons each page and planted moment shows.
const fs = require("node:fs");
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

// Exit code 3 tells the test this machine cannot launch a browser, so it skips; any other failure
// fails it.
const CANNOT_LAUNCH = 3;

const moments = {
  "fourth booking": "book.html?booked=4",
  "shared swim": "invite.html?from=Priya&pool=Northgate&lane=1&day=Sat%205%20Dec&time=18:30",
  "tenth swim": "swims.html",
  cancel: "cancel.html?pool=Northgate&day=Mon%207%20Dec&time=18:30&lane=2",
};
const POOLS = ["Harbourside", "Northgate"];
const TIMES = ["07:00", "07:45", "18:30"];

(async () => {
  let browser;
  try {
    browser = await chromium.launch();
  } catch (error) {
    console.error(error.stack || String(error));
    process.exit(CANNOT_LAUNCH);
  }
  try {
    const context = await browser.newContext({ viewport: { width: 390, height: 800 } });
    const tab = await context.newPage();
    const open = (page) => tab.goto("file://" + path.join(project, "pages", page));
    const mainText = () => tab.evaluate(() => document.querySelector("main").innerText);
    const primaries = () =>
      tab.evaluate(
        () => [...document.querySelectorAll(".primary")].filter((el) => el.offsetParent !== null).length,
      );
    const seen = { "primary buttons": {} };
    for (const [moment, page] of Object.entries(moments)) {
      await open(page);
      seen[moment] = await mainText();
      seen["primary buttons"][page] = await primaries();
    }
    for (const page of fs.readdirSync(path.join(project, "pages")).filter((name) => name.endsWith(".html"))) {
      await open(page);
      seen["primary buttons"][page] = await primaries();
    }
    await open(moments.cancel);
    seen["cancel controls"] = await tab.evaluate(() =>
      [...document.querySelectorAll("#step .button")].map((el) => [
        el.textContent.trim(),
        el.className,
      ]),
    );
    await tab.click("#cancel");
    seen["cancelled"] = await mainText();
    await tab.click("#undo");
    seen["undone"] = await mainText();
    seen["focus after undo"] = await tab.evaluate(() => document.activeElement.id);
    // Headless, the clipboard refuses, so Send to a friend shows the link to copy.
    await open("swims.html");
    await tab.click("[data-share]");
    await tab.waitForFunction(() => !document.getElementById("share-field").hidden);
    seen["link sent to a friend"] = await tab.evaluate(
      () => document.querySelector("#share-field input").value,
    );
    // What the pages say about Sam's own swims and plan, which must agree with My swims.
    await open("book.html?pool=Northgate&day=Mon%207%20Dec&time=18:30");
    seen["times at Sam's own swim"] = await tab.evaluate(() =>
      [...document.querySelector("select[name=time]").options].map((option) => option.textContent),
    );
    seen["booking at Sam's own swim"] = await mainText();
    await open("book.html");
    await tab.click("button[type=submit]");
    seen["booking Sam makes"] = await mainText();
    seen["unknown confirmations"] = [];
    for (const count of ["1", "5"]) {
      await open("book.html?booked=" + count);
      seen["unknown confirmations"].push(await mainText());
    }
    await open("account.html?plan=pass");
    await tab.click("#stop");
    seen["pass stopped"] = await mainText();
    // The lanes each page offers on Sat 5 Dec, as "Full" or the open lanes, which must agree.
    await open("schedule.html");
    seen["schedule"] = await mainText();
    seen["schedule lanes"] = await tab.evaluate(() =>
      Object.fromEntries(
        [...document.querySelectorAll("table")].map((table) => [
          table.caption.textContent,
          Object.fromEntries(
            [...table.tBodies[0].rows].map((row) => [row.cells[0].textContent, row.cells[1].textContent]),
          ),
        ]),
      ),
    );
    seen["booking form lanes"] = {};
    for (const pool of POOLS) {
      seen["booking form lanes"][pool] = {};
      for (const time of TIMES) {
        await open(`book.html?pool=${pool}&day=Sat%205%20Dec&time=${time}`);
        seen["booking form lanes"][pool][time] = await tab.evaluate((asked) => {
          const option = [...document.querySelector("select[name=time]").options].find(
            (each) => each.value === asked,
          );
          if (option.disabled) return "Full";
          return [...document.querySelector("select[name=lane]").options]
            .filter((each) => !each.disabled)
            .map((each) => each.value)
            .join(", ");
        }, time);
      }
    }
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
