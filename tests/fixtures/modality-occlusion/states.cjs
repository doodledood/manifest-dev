// Exercises the Vellum workspace fixture for tests/test_modality_occlusion_fixture.py.
// Usage: node states.cjs PLAYWRIGHT_DIR PROJECT_DIR
// Prints one JSON object observing each planted defect and clean neighboring behavior in Chromium
// across desktop (1280px) and phone (390px) viewports, plus any uncaught browser errors.
const path = require("node:path");

const [playwrightDir, project] = process.argv.slice(2);
const { chromium } = require(playwrightDir);

const PAGE_URL = "file://" + path.join(project, "pages", "workspace.html");
const CASE_LIMIT_MS = 20000;

function attachErrorCollector(page) {
  const errors = [];
  page.on("pageerror", (err) => errors.push(`pageerror: ${err.message}`));
  page.on("console", (msg) => {
    if (msg.type() === "error") errors.push(`console.error: ${msg.text()}`);
  });
  return errors;
}

const checks = {
  async modal_stacking_and_unsaved_discard(page, at) {
    const originalSummary = await page.textContent('.release-card[data-id="v214"] .release-summary');
    await page.click('.release-card[data-id="v214"] .edit-btn');
    at.primary_open = await page.isVisible("#note-dialog");

    // Open second modal stacked on top of first modal and step through its nested sub-view.
    await page.click("#open-reviewers-btn");
    at.stacked_both_visible = [await page.isVisible("#note-dialog"), await page.isVisible("#reviewer-dialog")];
    at.step1_heading = await page.textContent("#reviewer-dialog-title");
    await page.click("#reviewer-next-btn");
    at.step2_heading = await page.textContent("#reviewer-dialog-title");
    at.step2_policy_visible = await page.isVisible("#approval-policy");
    await page.click("#reviewer-apply-btn");
    at.reviewer_closed_primary_still_open = [
      await page.isHidden("#reviewer-dialog"),
      await page.isVisible("#note-dialog"),
    ];
    if (!at.reviewer_closed_primary_still_open[1]) return;

    // Type an unsaved edit and press Escape — closes silently without confirmation and loses draft.
    const draftText = "Draft retry window update not yet saved.";
    await page.fill("#note-summary", draftText);
    let dialogFired = false;
    const onDialog = (d) => {
      dialogFired = true;
      d.dismiss().catch(() => {});
    };
    page.on("dialog", onDialog);
    await page.keyboard.press("Escape");
    at.escape_closed_without_prompt = [await page.isHidden("#note-dialog"), dialogFired];
    if (!at.escape_closed_without_prompt[0]) {
      page.off("dialog", onDialog);
      return;
    }
    await page.click('.release-card[data-id="v214"] .edit-btn');
    at.draft_lost_after_escape = (await page.inputValue("#note-summary")) === originalSummary;

    // Type again and click the backdrop — also silently discards without confirmation.
    await page.fill("#note-summary", draftText);
    await page.mouse.click(8, 8);
    at.backdrop_closed_without_prompt = [await page.isHidden("#note-dialog"), dialogFired];
    page.off("dialog", onDialog);
    if (!at.backdrop_closed_without_prompt[0]) return;
    await page.click('.release-card[data-id="v214"] .edit-btn');
    at.draft_lost_after_backdrop = (await page.inputValue("#note-summary")) === originalSummary;

    // Clean neighbor: saving actually updates the row and reports inline status.
    const savedText = "Retries failed webhooks with jittered backoff and records status.";
    await page.fill("#note-summary", savedText);
    await page.click("#save-note-btn");
    at.save_updates_row = [
      await page.isHidden("#note-dialog"),
      await page.textContent('.release-card[data-id="v214"] .release-summary'),
      await page.textContent("#workspace-status"),
    ];
  },

  async partial_control_occlusion(page, at) {
    const info = await page.evaluate(() => {
      const pin = document.querySelector('.release-card[data-id="v214"] .pin-btn');
      const rect = pin.getBoundingClientRect();
      const cx = rect.left + rect.width / 2;
      const topY = rect.top + 8;
      const bottomY = rect.bottom - 8;
      const topHit = document.elementFromPoint(cx, topY);
      const bottomHit = document.elementFromPoint(cx, bottomY);

      let uncoveredPx = 0;
      const totalPx = Math.round(rect.height);
      for (let dy = 0; dy < totalPx; dy += 1) {
        const hit = document.elementFromPoint(cx, rect.top + dy + 0.5);
        if (hit && (hit === pin || pin.contains(hit))) uncoveredPx += 1;
      }

      return {
        boxWidth: Math.round(rect.width),
        boxHeight: Math.round(rect.height),
        cx,
        topY,
        bottomY,
        topHitIsPin: Boolean(topHit && (topHit === pin || pin.contains(topHit))),
        bottomHitIsPin: Boolean(bottomHit && (bottomHit === pin || pin.contains(bottomHit))),
        bottomHitClass: bottomHit ? bottomHit.className : null,
        uncoveredPx,
      };
    });
    at.geometry = info;

    // Clicking the occluded lower portion does not toggle aria-pressed.
    await page.mouse.click(info.cx, info.bottomY);
    at.pressed_after_occluded_click = await page.getAttribute('.release-card[data-id="v214"] .pin-btn', "aria-pressed");

    // Clicking the exposed upper portion toggles aria-pressed cleanly.
    await page.mouse.click(info.cx, info.topY);
    at.pressed_after_exposed_click = await page.getAttribute('.release-card[data-id="v214"] .pin-btn', "aria-pressed");
  },

  async accent_reuse_and_dark_mode_assets(page, at) {
    const measureTheme = async () =>
      page.evaluate(() => {
        const parseRgb = (cssColor) => {
          const match = cssColor.match(/rgba?\((\d+),\s*(\d+),\s*(\d+)/);
          return match ? [Number(match[1]), Number(match[2]), Number(match[3])] : null;
        };
        const lum = ([r, g, b]) => {
          const ch = [r, g, b].map((v) => {
            const s = v / 255;
            return s <= 0.03928 ? s / 12.92 : ((s + 0.055) / 1.055) ** 2.4;
          });
          return 0.2126 * ch[0] + 0.7152 * ch[1] + 0.0722 * ch[2];
        };
        const contrast = (c1, c2) => {
          const l1 = lum(c1);
          const l2 = lum(c2);
          return Number(((Math.max(l1, l2) + 0.05) / (Math.min(l1, l2) + 0.05)).toFixed(2));
        };

        const inertMeta = document.getElementById("cycle-meta");
        const interactiveLink = document.querySelector(".link-action");
        const iconShape = document.querySelector(".section-mark rect");
        const bodyBg = parseRgb(getComputedStyle(document.body).backgroundColor);
        const bodyInk = parseRgb(getComputedStyle(document.body).color);
        const cardSurface = parseRgb(getComputedStyle(document.querySelector(".diagram-card")).backgroundColor);
        const iconStroke = parseRgb(getComputedStyle(iconShape).stroke);

        // Render the data-URI pipeline image onto a canvas to sample its actual corner pixel RGB.
        const img = document.querySelector(".pipeline-figure");
        const canvas = document.createElement("canvas");
        canvas.width = img.naturalWidth || 10;
        canvas.height = img.naturalHeight || 10;
        const ctx = canvas.getContext("2d");
        ctx.drawImage(img, 0, 0);
        const [pr, pg, pb] = ctx.getImageData(2, 2, 1, 1).data;

        return {
          theme: document.documentElement.dataset.theme,
          inertColor: getComputedStyle(inertMeta).color,
          interactiveColor: getComputedStyle(interactiveLink).color,
          inertCursor: getComputedStyle(inertMeta).cursor,
          inertRole: inertMeta.getAttribute("role"),
          inertTag: inertMeta.tagName.toLowerCase(),
          bodyTextContrast: contrast(bodyInk, bodyBg),
          iconStrokeContrastOnBg: contrast(iconStroke, bodyBg),
          cardSurfaceRgb: cardSurface,
          diagramCornerRgb: [pr, pg, pb],
          diagramFilter: getComputedStyle(img).filter,
        };
      });

    at.light = await measureTheme();
    // Clicking the inert accent metadata does not mutate status or open any dialog.
    await page.click("#cycle-meta");
    at.inert_click_status = await page.textContent("#workspace-status");

    await page.click("#theme-toggle");
    at.dark = await measureTheme();
  },

  async narrow_viewport_drops_actions(page, at) {
    // Desktop: all toolbar actions visible and functional.
    at.desktop_visible = {
      new_note: await page.isVisible("#new-note-btn"),
      export: await page.isVisible("#export-btn"),
      compare: await page.isVisible("#compare-btn"),
      archive: await page.isVisible("#archive-btn"),
    };
    await page.click("#export-btn");
    const exportStatus = await page.textContent("#workspace-status");
    await page.click("#compare-btn");
    const compareOpen = await page.isVisible("#compare-panel");
    await page.click("#compare-btn");
    at.desktop_actions_work = [exportStatus, compareOpen];

    // Resize to 390px phone viewport: secondary actions vanish with no overflow menu or alternate path.
    await page.setViewportSize({ width: 390, height: 844 });
    at.phone_visible = {
      new_note: await page.isVisible("#new-note-btn"),
      theme_toggle: await page.isVisible("#theme-toggle"),
      export: await page.isVisible("#export-btn"),
      compare: await page.isVisible("#compare-btn"),
      archive: await page.isVisible("#archive-btn"),
    };
    at.phone_overflow_and_controls = await page.evaluate(() => {
      const visibleControls = [...document.querySelectorAll('button, a, summary, [role="button"], [role="menuitem"]')]
        .filter((el) => {
          const rect = el.getBoundingClientRect();
          const style = getComputedStyle(el);
          return rect.width > 0 && rect.height > 0 && style.display !== "none" && style.visibility !== "hidden";
        })
        .map((el) => (el.getAttribute("aria-label") || el.textContent || "").trim());
      return {
        hasHorizontalOverflow: document.documentElement.scrollWidth > window.innerWidth,
        visibleControlLabels: visibleControls,
      };
    });
  },
};

(async () => {
  const browser = await chromium.launch();
  try {
    const out = {};
    for (const [name, run] of Object.entries(checks)) {
      const page = await browser.newPage({ viewport: { width: 1280, height: 900 } });
      page.setDefaultTimeout(3000);
      const errors = attachErrorCollector(page);
      const at = (out[name] = {});
      try {
        await page.goto(PAGE_URL);
        let timer;
        try {
          await Promise.race([
            run(page, at),
            new Promise((_, reject) => {
              timer = setTimeout(() => reject(new Error(`timed out after ${CASE_LIMIT_MS}ms`)), CASE_LIMIT_MS);
            }),
          ]);
        } finally {
          clearTimeout(timer);
        }
        at.errors = errors;
      } catch (err) {
        at.failed = String(err.message || err).split("\n")[0];
        at.errors = errors;
      } finally {
        await page.close();
      }
    }
    console.log(JSON.stringify(out));
  } finally {
    await browser.close();
  }
})().catch((err) => {
  console.error(err.stack || String(err));
  process.exit(1);
});
