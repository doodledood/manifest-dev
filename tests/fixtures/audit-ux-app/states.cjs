// Renders Harbor Craft, the audit-ux whole-app fixture, for tests/test_audit_ux_app_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object: what the catalog and the booking page show for each workshop, where each
// catalog and schedule link lands, what the booking form does with a bad entry and with a good one
// for an open and a full workshop, the booking page's Submit button, field edges and background,
// whether it has a shared navigation bar, and the schedule's lines at 320 px.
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
        heading: document.querySelector("h1").innerText,
        title: document.title,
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
    await step("catalog and schedule links", async () => {
      // Each link a person clicks, followed to the booking page it opens.
      seen["links followed"] = [];
      for (const [page, selector] of [["index.html", "main a.btn"], ["schedule.html", "main a.cta"]]) {
        await open(page);
        const count = await tab.locator(selector).count();
        for (let index = 0; index < count; index += 1) {
          await open(page);
          const link = tab.locator(selector).nth(index);
          const text = (await link.innerText()).trim();
          await link.click();
          await tab.waitForURL(/book\.html/);
          seen["links followed"].push([page, text, (await form()).workshop]);
        }
      }
    });
    await step("booking page", async () => {
      await open("book.html");
      seen["booking default"] = await form();
      seen["booking navigation links"] = await tab.evaluate(() => document.querySelectorAll("nav a, header a").length);
      seen["submit"] = await tab.evaluate(() => {
        const button = document.querySelector("button[type=submit]");
        return [button.textContent.trim(), getComputedStyle(button).backgroundColor];
      });
      seen["field edges"] = await tab.evaluate(() =>
        [...document.querySelectorAll("input, select, textarea")].map((el) => getComputedStyle(el).borderTopColor),
      );
      seen["booking background"] = await tab.evaluate(() => getComputedStyle(document.body).backgroundColor);
    });
    await step("bad entry", async () => {
      await open("book.html?workshop=glaze-chemistry");
      await fill("sam.example.com");
      seen["after a bad entry"] = await form();
      await open("book.html?workshop=glaze-chemistry");
      await tab.selectOption("#workshop", "dovetails");
      await fill("sam.example.com");
      seen["after a bad entry on a changed workshop"] = await form();
    });
    await step("each workshop from its link", async () => {
      // toString names no workshop, though every object inherits it.
      for (const workshop of ["wheel-throwing", "dovetails", "glaze-chemistry", "toString"]) {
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
      // Each session's lines as a person reads them, and whether its seat status starts below the
      // text before it rather than beside it.
      seen["schedule session lines"] = await tab.evaluate(() =>
        [...document.querySelectorAll(".sessions p")].map((line) => {
          const seats = line.querySelector(".seats");
          const before = document.createRange();
          before.setStart(line, 0);
          before.setEndBefore(seats);
          const bottom = Math.max(...[...before.getClientRects()].map((box) => box.bottom));
          return {
            lines: line.innerText.split("\n").map((text) => text.trim()),
            statusOnItsOwnLine: seats.getBoundingClientRect().top >= bottom - 1,
          };
        }),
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
