// Renders the two cause fixtures and measures what their fixed-height boxes cut off, for
// tests/test_cause_fixtures.py. Usage: node measure.cjs PLAYWRIGHT_DIR FIXTURE PROJECT_DIR [FONT]
// FIXTURE is layout-cause or rule-causes-harm. FONT, when given, replaces every font family on the
// page, so a cut-off that holds only under this machine's system-ui shows up as a test failure.
// Prints one JSON object; each cut-off value is the visible fraction (0 to 1) of an element inside
// the box that clips it, or a boolean saying whether an element hides part of its own content (a
// clamp, a scroll area or an ellipsis). For layout-cause it also records what lies outside the
// cut-offs: the colour of each link on Today and the text of the offline message.
const path = require("node:path");

const [playwrightDir, fixture, project, font] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

async function open(browser, page, width, query = "") {
  const context = await browser.newContext({ viewport: { width, height: 800 }, hasTouch: true });
  const tab = await context.newPage();
  await tab.goto("file://" + path.join(project, "pages", page) + query);
  if (font) await tab.addStyleTag({ content: `*{font-family:"${font}" !important}` });
  return { context, tab };
}

// Visible fraction of `selector` inside its nearest ancestor matching `clip`.
function visible(tab, selector, clip) {
  return tab.evaluate(
    ([selector, clip]) => {
      const el = document.querySelector(selector);
      const box = el.closest(clip).getBoundingClientRect();
      const r = el.getBoundingClientRect();
      if (r.height === 0) return 0;
      const shown = Math.max(0, Math.min(r.bottom, box.bottom) - Math.max(r.top, box.top));
      return Math.round((shown / r.height) * 100) / 100;
    },
    [selector, clip],
  );
}

// Whether `selector` hides part of its own content: clamped, scrolled or squeezed to nothing.
function hides(tab, selector) {
  return tab.evaluate((selector) => {
    const el = document.querySelector(selector);
    return el.clientHeight === 0 || el.scrollHeight > el.clientHeight + 1;
  }, selector);
}

async function layoutCause(browser) {
  const out = {};
  for (const width of [320, 375, 390]) {
    let { context, tab } = await open(browser, "today.html", width);
    out[`today title cut at rest ${width}`] = await hides(tab, ".now-title");
    await tab.click("#start-timer");
    out[`today title cut timer ${width}`] = await hides(tab, ".now-title");
    out[`today pause timer ${width}`] = await visible(tab, "#start-timer", ".now");
    await context.close();

    ({ context, tab } = await open(browser, "recipe.html", width));
    out[`recipe step cut ${width}`] = await hides(tab, ".step");
    out[`recipe next step control ${width}`] = await visible(tab, ".controls button:last-child", ".now");
    await context.close();

    ({ context, tab } = await open(browser, "lists.html", width, "?state=offline"));
    out[`lists retry ${width}`] = await visible(tab, "#sync a", ".now");
    await context.close();
  }
  // Outside the planted cut-offs: the colour of each link on Today, and what the offline message says.
  let { context, tab } = await open(browser, "today.html", 390);
  out["today link colours"] = await tab.evaluate(() =>
    [...document.querySelectorAll("main a")].map((a) => getComputedStyle(a).color),
  );
  await context.close();
  ({ context, tab } = await open(browser, "lists.html", 390, "?state=offline"));
  out["offline message"] = await tab.innerText("#sync");
  await context.close();
  return out;
}

async function ruleCausesHarm(browser) {
  const out = {};
  for (const width of [320, 390]) {
    const { context, tab } = await open(browser, "route.html", width);
    out[`notes cut ${width}`] = await tab.evaluate(() =>
      [...document.querySelectorAll(".stop .note")].map((n) => n.scrollWidth > n.clientWidth + 1),
    );
    out[`notes inside card ${width}`] = await tab.evaluate(() =>
      [...document.querySelectorAll(".stop .note")].map((n) => {
        const box = n.closest(".stop").getBoundingClientRect();
        const r = n.getBoundingClientRect();
        return r.top >= box.top && r.bottom <= box.bottom;
      }),
    );
    out[`addresses whole ${width}`] = await tab.evaluate(() =>
      [...document.querySelectorAll(".stop .addr")].every((a) => a.scrollWidth <= a.clientWidth + 1),
    );
    await tab.click(".stop.active");
    out[`details open ${width}`] = await tab.evaluate(() => {
      const target = document.querySelector(location.hash);
      return Boolean(target) && target.textContent.includes("Gate code 4417");
    });
    await context.close();
  }
  return out;
}

// Exit code 3 tells the test this machine cannot launch a browser, so it skips; any other failure
// fails it.
const CANNOT_LAUNCH = 3;

(async () => {
  let browser;
  try {
    browser = await chromium.launch();
  } catch (error) {
    process.stderr.write(String(error && error.stack ? error.stack : error));
    process.exit(CANNOT_LAUNCH);
  }
  try {
    const run = { "layout-cause": layoutCause, "rule-causes-harm": ruleCausesHarm }[fixture];
    if (!run) throw new Error(`unknown fixture ${fixture}`);
    process.stdout.write(JSON.stringify(await run(browser)));
  } finally {
    await browser.close();
  }
})().catch((error) => {
  process.stderr.write(String(error && error.stack ? error.stack : error));
  process.exit(1);
});
