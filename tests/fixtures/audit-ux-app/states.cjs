// Renders Harbor Craft, the audit-ux whole-app fixture, for tests/test_audit_ux_app_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object: what the catalog and the booking page show for each workshop, what the
// booking form does with a bad entry and with a good one for an open and a full workshop, the
// booking page's Submit button and field edges, and whether it has a menu.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

// Exit code 3 tells the test this machine cannot launch a browser, so it skips; any other failure
// fails it.
const CANNOT_LAUNCH = 3;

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
    tab.setDefaultTimeout(5000);
    const open = (page) => tab.goto("file://" + path.join(project, "pages", page));
    const seen = { failed: {} };
    const step = async (name, run) => {
      try {
        await run();
      } catch (error) {
        seen.failed[name] = String(error.message || error).split("\n")[0];
      }
    };
    const fill = async (email) => {
      await tab.fill("#full-name", "Sam Lee");
      await tab.fill("#email", email);
      await tab.fill("#phone", "555 0100");
      await tab.click("button[type=submit]");
    };
    const form = () =>
      tab.evaluate(() => ({
        values: ["full-name", "email", "phone"].map((id) => document.getElementById(id).value),
        workshop: document.getElementById("workshop").value,
        summary: document.querySelector(".summary").innerText,
        confirmed: document.getElementById("confirmed").offsetParent ? document.getElementById("confirmed").innerText : "",
        formShown: document.getElementById("booking-form").offsetParent !== null,
        invalid: [...document.querySelectorAll("[aria-invalid=true]")].length,
      }));
    await step("catalog", async () => {
      await open("index.html");
      seen["catalog"] = await tab.evaluate(() => document.querySelector("main").innerText);
      seen["catalog buttons"] = await tab.evaluate(() =>
        [...document.querySelectorAll("main a.btn")].map((a) => a.textContent.trim()),
      );
    });
    await step("booking page", async () => {
      await open("book.html");
      seen["booking default"] = await form();
      seen["booking menu links"] = await tab.evaluate(() => document.querySelectorAll("nav a, header a").length);
      seen["submit"] = await tab.evaluate(() => {
        const button = document.querySelector("button[type=submit]");
        return [button.textContent.trim(), getComputedStyle(button).backgroundColor];
      });
      seen["field edges"] = await tab.evaluate(() =>
        [...document.querySelectorAll("input, select, textarea")].map((el) => getComputedStyle(el).borderTopColor),
      );
    });
    await step("bad entry", async () => {
      await open("book.html?workshop=glaze-chemistry");
      await fill("sam.example.com");
      seen["after a bad entry"] = await form();
    });
    await step("each workshop from its link", async () => {
      for (const workshop of ["wheel-throwing", "dovetails", "glaze-chemistry"]) {
        await open("book.html?workshop=" + workshop);
        seen["from link " + workshop] = await form();
      }
      await tab.selectOption("#workshop", "dovetails");
      seen["after choosing dovetails"] = await form();
    });
    await step("good entries", async () => {
      await open("book.html?workshop=glaze-chemistry");
      await fill("sam@example.com");
      seen["booked glaze"] = await form();
      await open("book.html?workshop=dovetails");
      await fill("sam@example.com");
      seen["booked dovetails"] = await form();
    });
    await step("schedule at 320", async () => {
      await tab.setViewportSize({ width: 320, height: 800 });
      await open("schedule.html");
      // Each seat status and the text the line shows before it, so a line that starts with a
      // separator shows up.
      seen["schedule seat lines"] = await tab.evaluate(() =>
        [...document.querySelectorAll(".seats")].map((seats) => [
          (seats.previousSibling ? seats.previousSibling.textContent : "").trim().slice(-1),
          getComputedStyle(seats).display,
        ]),
      );
    });
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
