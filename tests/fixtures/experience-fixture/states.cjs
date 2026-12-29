// Renders the Tidepool fixture's planted moments for tests/test_experience_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object mapping each moment to the text a person sees there (hidden elements
// excluded), plus the classes on the cancel step's controls, what clicking its cancel control
// shows, the links My swims and the booking confirmation give for a friend and the labels on
// their share buttons, what the pages say about Sam's own swims and plan,
// the lanes the schedule and the booking form each offer on Sat 5 Dec, where the schedule's open
// times and the landing page's links lead, what join and sign in say about each field, what the
// booking page says once join or sign in sends someone there and once they book, and how many
// primary buttons each page and planted moment shows.
const fs = require("node:fs");
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

const moments = {
  "fourth booking": "book.html?booked=4",
  "shared swim": "invite.html?from=Priya&pool=Northgate&lane=1&day=Sat%205%20Dec&time=18:30",
  "tenth swim": "swims.html",
  cancel: "cancel.html?pool=Northgate&day=Mon%207%20Dec&time=18:30&lane=2",
};
const POOLS = ["Harbourside", "Northgate"];
const TIMES = ["07:00", "07:45", "18:30"];

(async () => {
  const browser = await chromium.launch();
  try {
    const context = await browser.newContext({ viewport: { width: 390, height: 800 } });
    const tab = await context.newPage();
    tab.setDefaultTimeout(5000);
    const open = (page) => tab.goto("file://" + path.join(project, "pages", page));
    const mainText = () => tab.evaluate(() => document.querySelector("main").innerText);
    const primaries = () =>
      tab.evaluate(
        () => [...document.querySelectorAll(".primary")].filter((el) => el.offsetParent !== null).length,
      );
    const seen = { "primary buttons": {}, failed: {} };
    // Each group records its own failure, so one missing element fails only the checks that read it.
    const step = async (name, run) => {
      try {
        await run();
      } catch (error) {
        seen.failed[name] = String(error.message || error).split("\n")[0];
      }
    };
    await step("planted moments and primary buttons", async () => {
      for (const [moment, page] of Object.entries(moments)) {
        await open(page);
        seen[moment] = await mainText();
        seen["primary buttons"][page] = await primaries();
      }
      for (const page of fs.readdirSync(path.join(project, "pages")).filter((name) => name.endsWith(".html"))) {
        await open(page);
        seen["primary buttons"][page] = await primaries();
      }
    });
    await step("cancel step", async () => {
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
    });
    await step("a cancel link with a broken time", async () => {
      await open("cancel.html?pool=Northgate&day=Mon%207%20Dec&time=soon&lane=2");
      seen["cancel with a broken time"] = await mainText();
    });
    await step("a full time asked for", async () => {
      await open("book.html?pool=Harbourside&day=Sat%205%20Dec&time=18:30");
      seen["booking a full time"] = await mainText();
    });
    await step("send to a friend", async () => {
      // Headless, the clipboard refuses, so the share button shows the link to copy.
      await open("swims.html");
      await tab.click("[data-share]");
      await tab.waitForFunction(() => !document.getElementById("share-field").hidden);
      seen["link sent to a friend"] = await tab.evaluate(
        () => document.querySelector("#share-field input").value,
      );
    });
    await step("the confirmation's link for a friend", async () => {
      await open("book.html?booked=4");
      await tab.click("#c-share");
      await tab.waitForFunction(() => !document.getElementById("c-share-field").hidden);
      seen["link the confirmation gives"] = await tab.evaluate(
        () => document.querySelector("#c-share-field input").value,
      );
    });
    await step("share buttons", async () => {
      seen["share buttons"] = [];
      for (const page of ["swims.html", "book.html?booked=4"]) {
        await open(page);
        seen["share buttons"].push(
          ...(await tab.evaluate(() =>
            [...document.querySelectorAll("[data-share]")].map((b) => b.textContent.trim()),
          )),
        );
      }
    });
    await step("Sam's swims and plan", async () => {
      // What the pages say about Sam's own swims and plan, which must agree with My swims.
      await open("book.html?pool=Northgate&day=Mon%207%20Dec&time=18:30");
      seen["times at Sam's own swim"] = await tab.evaluate(() =>
        [...document.querySelector("select[name=time]").options].map((option) => option.textContent),
      );
      seen["booking at Sam's own swim"] = await mainText();
      await open("book.html?pool=Northgate&time=07:00&lane=1");
      seen["lane note after a taken lane"] = [await tab.textContent("#adjusted")];
      await tab.selectOption("select[name=lane]", "3");
      seen["lane note after a taken lane"].push(await tab.textContent("#adjusted"));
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
    });
    await step("lanes on Sat 5 Dec", async () => {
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
    });
    await step("schedule slots", async () => {
      // Each open time on the schedule opens the booking form on that slot.
      await open("schedule.html");
      seen["schedule slots"] = await tab.evaluate(() =>
        [...document.querySelectorAll("td a")].map((link) => [link.getAttribute("aria-label"), link.getAttribute("href")]),
      );
      await tab.click('a[aria-label="Book a lane at Northgate, 07:45"]');
      seen["booking form from a schedule slot"] = await tab.evaluate(() => {
        const form = document.getElementById("book");
        return [form.pool.value, form.day.value, form.time.value, document.getElementById("adjusted").textContent];
      });
    });
    await step("landing links", async () => {
      await open("index.html");
      seen["landing links"] = await tab.evaluate(() =>
        [...document.querySelectorAll("main a")].map((link) => [link.textContent, link.getAttribute("href")]),
      );
    });
    await step("join and sign in", async () => {
      // Join and sign in: a hint before typing, and each error beside its field, outside its name.
      const fields = () =>
        tab.evaluate(() =>
          [...document.querySelectorAll("form input")].map((input) => [
            [...input.labels].map((label) => label.textContent).join(" "),
            input.getAttribute("aria-invalid"),
            (input.getAttribute("aria-describedby") || "")
              .split(" ")
              .map((id) => document.getElementById(id))
              .filter((el) => el && !el.hidden)
              .map((el) => el.textContent)
              .join(" "),
          ]),
        );
      await open("invite.html");
      seen["join before typing"] = await fields();
      await tab.click("button[type=submit]");
      seen["join sent empty"] = await fields();
      await tab.fill("input[name=name]", "Sam Lee");
      await tab.fill("input[name=email]", "sam.example.com");
      await tab.fill("input[name=password]", "short");
      await tab.click("button[type=submit]");
      seen["join with a short password"] = await fields();
      await open("signin.html");
      await tab.click("button[type=submit]");
      seen["sign in sent empty"] = await fields();
    });
    await step("join and sign in arrive", async () => {
      // A valid form goes on to booking, which says what happened where the person can see it.
      const note = async () => ((await tab.isVisible("#arrived")) ? (await tab.innerText("#arrived")).trim() : "");
      const arrived = async () => {
        await tab.waitForURL(/book\.html/);
        return [path.basename(new URL(tab.url()).pathname), await note()];
      };
      await open("invite.html");
      await tab.fill("input[name=name]", "Sam Lee");
      await tab.fill("input[name=email]", "sam@example.com");
      await tab.fill("input[name=password]", "long enough");
      await tab.click("button[type=submit]");
      seen["joined"] = await arrived();
      await tab.click("#book button[type=submit]");
      seen["arrival note once booked"] = await note();
      await open("signin.html");
      await tab.fill("input[name=email]", "sam@example.com");
      await tab.fill("input[name=password]", "long enough");
      await tab.click("button[type=submit]");
      seen["signed in"] = await arrived();
      // toString names no arrival, though every object inherits it.
      await open("book.html?arrived=toString");
      seen["arrived from an unknown door"] = await note();
    });
    console.log(JSON.stringify(seen));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error.stack || String(error));
  process.exit(1);
});
