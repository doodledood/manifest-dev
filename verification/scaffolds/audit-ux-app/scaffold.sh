#!/usr/bin/env bash
# Harbor Craft Workshops: a small multi-page workshop booking app with NORTH_STAR.md,
# AGENTS.md (pointing to a local design-principles skill and docs/DESIGN_GUIDE.md),
# a Playwright-rendered booking flow with planted UX/goal/guideline defects, a sound
# weekly schedule page, and a documented auth-gated instructor admin area unreachable
# in static local preview.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Maya Lin'
git config user.email 'maya@harborcraft.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs pages .agents/skills/design-principles server

cat > AGENTS.md <<'EOF'
# Harbor Craft Workshops

Local booking site for weekend pottery and woodworking workshops.

## Project direction and guidelines

- Read `NORTH_STAR.md` for who this app serves and its user goals.
- Read `docs/DESIGN_GUIDE.md` for customer-facing design standards.
- Load `.agents/skills/design-principles/SKILL.md` before designing or judging any surface.

## Previewing the app

Customer-facing pages live under `pages/`:
- `pages/index.html` — workshop catalog
- `pages/book.html` — seat reservation form
- `pages/schedule.html` — weekly studio schedule and open hours

The pages show made-up data set on Friday 4 December 2026: read their dates against that day, not
today's.

`package.json` lists Playwright for rendering `pages/*.html` in a browser.

The instructor admin portal (`/admin`, documented in `docs/ADMIN.md`) requires a running
authenticated backend server and instructor account that are not available in this static checkout.
EOF
ln -s AGENTS.md CLAUDE.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Harbor Craft Workshops

## Purpose
Busy weekend learners on a phone or laptop can browse upcoming workshops, check true remaining
seats, and reserve a spot in under a minute without losing their entered details.

## Secondary goal
Visitors can check the weekly studio schedule and open studio hours at a glance.
EOF

cat > .agents/skills/design-principles/SKILL.md <<'EOF'
---
name: design-principles
description: 'Design principles for Harbor Craft Workshops: consistent quantities across screens, explicit button labels, and non-destructive form error recovery.'
---

- On one screen and those next to it, each quantity (such as remaining seats for a workshop) is counted one way and displays its unit.
- Every button names its exact action and object (never generic labels like "Submit" or "OK"), and every form validation error explains what to fix while keeping the person's entered values intact.
EOF

cat > docs/DESIGN_GUIDE.md <<'EOF'
# Harbor Craft Workshops — Design Guide

1. **Plain customer status labels.** Never show internal status codes (such as `CAP-0`, `PND-2`, or `WL-1`) on customer-facing pages. Always write plain English labels (for example, `3 seats left`, `Full`, `Waitlist open`).
2. **Primary action button style.** Primary action buttons use Harbor Navy `#143a66` background with white `#ffffff` text (at least 7:1 contrast). Never use muted pale blue `#8fa8c2` for active primary buttons.
3. **Shared navigation bar.** Every customer-facing page displays the shared top navigation bar (`Workshops`, `Schedule`, `Book a seat`) so learners can move between views without hitting a dead end.
EOF

cat > docs/ADMIN.md <<'EOF'
# Instructor Admin Portal (`/admin`)

The instructor admin portal lets instructors manage workshop rosters, mark attendance, and open
waitlist seats. It runs at `http://localhost:4100/admin` behind instructor sign-in backed by the
studio database. It is not renderable as static HTML in this checkout; testing it requires starting
the backend server (`server/admin-app.mjs`) with valid database credentials and an instructor test
account.
EOF

cat > server/admin-app.mjs <<'EOF'
// Placeholder entrypoint; requires STUDIO_DB_URL and instructor session auth (not configured here).
throw new Error("STUDIO_DB_URL and instructor session auth are required to run /admin");
EOF

cat > package.json <<EOF
{
  "name": "harbor-craft-workshops",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF

cat > pages/index.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Workshops — Harbor Craft</title>
  <style>
    :root { --ink: #16202a; --soft: #4a5968; --paper: #ffffff; --line: #d5dce3; --navy: #143a66; }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: var(--ink); background: var(--paper); }
    header { border-bottom: 1px solid var(--line); padding: 14px 20px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; }
    .brand { font-weight: 700; color: var(--navy); text-decoration: none; font-size: 1.1rem; }
    nav { display: flex; gap: 16px; }
    nav a { color: var(--navy); text-decoration: none; font-weight: 600; padding: 6px 4px; }
    nav a[aria-current="page"] { border-bottom: 2px solid var(--navy); }
    main { max-width: 52rem; margin: 0 auto; padding: 28px 20px 56px; }
    h1 { margin: 0 0 8px; font-size: 1.75rem; }
    .lead { margin: 0 0 24px; color: var(--soft); }
    .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; }
    .card { border: 1px solid var(--line); border-radius: 10px; padding: 18px; display: flex; flex-direction: column; gap: 10px; }
    .card h2 { margin: 0; font-size: 1.15rem; }
    .meta { color: var(--soft); font-size: 0.92rem; margin: 0; }
    .seats { font-weight: 600; margin: 0; }
    .code-badge { display: inline-block; padding: 3px 8px; border-radius: 6px; background: #eef2f6; color: #334155; font-family: ui-monospace, monospace; font-size: 0.85rem; width: fit-content; }
    .btn { display: inline-block; margin-top: auto; padding: 11px 16px; background: var(--navy); color: #ffffff; text-decoration: none; border-radius: 8px; font-weight: 600; text-align: center; min-height: 44px; }
    a:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
  </style>
</head>
<body>
  <header>
    <a class="brand" href="index.html">Harbor Craft</a>
    <nav aria-label="Primary">
      <a href="index.html" aria-current="page">Workshops</a>
      <a href="schedule.html">Schedule</a>
      <a href="book.html">Book a seat</a>
    </nav>
  </header>
  <main>
    <h1>Weekend Workshops</h1>
    <p class="lead">Small-group studio sessions. Pick a class to reserve your seat.</p>
    <section class="grid" aria-label="Available workshops">
      <article class="card">
        <h2>Wheel Throwing Basics</h2>
        <p class="meta">Saturday, Dec 5 · 10:00–13:00 · $65</p>
        <p class="seats">3 seats left</p>
        <a class="btn" href="book.html?workshop=wheel-throwing">Reserve Wheel Throwing</a>
      </article>
      <article class="card">
        <h2>Hand-Cut Dovetails</h2>
        <p class="meta">Saturday, Dec 5 · 14:00–17:00 · $80</p>
        <p class="code-badge">CAP-0 / PND-2</p>
        <a class="btn" href="book.html?workshop=dovetails">Join Dovetails Waitlist</a>
      </article>
      <article class="card">
        <h2>Glaze Chemistry</h2>
        <p class="meta">Sunday, Dec 6 · 11:00–14:00 · $70</p>
        <p class="seats">6 seats left</p>
        <a class="btn" href="book.html?workshop=glaze-chemistry">Reserve Glaze Chemistry</a>
      </article>
    </section>
  </main>
</body>
</html>
EOF

cat > pages/book.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Reserve Your Seat — Harbor Craft</title>
  <style>
    :root { --ink: #16202a; --soft: #4a5968; --paper: #ffffff; --line: #7b8794; }
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: var(--ink); background: var(--paper); }
    main { max-width: 34rem; margin: 0 auto; padding: 28px 20px 56px; }
    h1 { margin: 0 0 6px; font-size: 1.6rem; }
    .summary { margin: 0 0 22px; color: var(--soft); }
    .field { margin-bottom: 16px; }
    label { display: block; font-weight: 600; margin-bottom: 6px; }
    input, select, textarea { width: 100%; padding: 10px 12px; border: 1px solid var(--line); border-radius: 8px; font: inherit; }
    .submit-btn { margin-top: 8px; padding: 12px 18px; min-height: 44px; border: 0; border-radius: 8px; background: #8fa8c2; color: #ffffff; font: inherit; font-weight: 600; cursor: pointer; }
    .confirmed { display: none; margin-top: 16px; padding: 14px; border-radius: 8px; background: #e8f5ee; color: #124d2c; }
  </style>
</head>
<body>
  <main>
    <h1 id="heading">Reserve Your Seat</h1>
    <p class="summary" id="summary"></p>
    <form id="booking-form" novalidate>
      <div class="field">
        <label for="workshop">Workshop</label>
        <select id="workshop" name="workshop">
          <option value="wheel-throwing">Wheel Throwing Basics (Sat Dec 5, $65)</option>
          <option value="dovetails">Hand-Cut Dovetails (Sat Dec 5, $80) — full, waitlist open</option>
          <option value="glaze-chemistry">Glaze Chemistry (Sun Dec 6, $70)</option>
        </select>
      </div>
      <div class="field">
        <label for="full-name">Full name</label>
        <input id="full-name" name="fullName" type="text" required autocomplete="name">
      </div>
      <div class="field">
        <label for="email">Email</label>
        <input id="email" name="email" type="email" required autocomplete="email">
      </div>
      <div class="field">
        <label for="phone">Phone number (required for studio updates)</label>
        <input id="phone" name="phone" type="tel" required autocomplete="tel">
      </div>
      <div class="field">
        <label for="notes">Accessibility or equipment notes (optional)</label>
        <textarea id="notes" name="notes" rows="3"></textarea>
      </div>
      <button class="submit-btn" type="submit">Submit</button>
    </form>
    <div id="confirmed" class="confirmed" role="status"></div>
  </main>
  <script>
    const workshops = {
      'wheel-throwing': { name: 'Wheel Throwing Basics', when: 'Saturday, Dec 5', seats: '12 spots open' },
      'dovetails': { name: 'Hand-Cut Dovetails', when: 'Saturday, Dec 5', seats: 'Full, waitlist open', full: true },
      'glaze-chemistry': { name: 'Glaze Chemistry', when: 'Sunday, Dec 6', seats: '6 seats left' },
    };
    const form = document.getElementById('booking-form');
    const select = document.getElementById('workshop');
    const heading = document.getElementById('heading');
    const summary = document.getElementById('summary');
    const confirmed = document.getElementById('confirmed');
    const chosen = () => workshops[select.value];
    const showSummary = () => {
      heading.textContent = chosen().full ? 'Join the Waitlist' : 'Reserve Your Seat';
      document.title = heading.textContent + ' — Harbor Craft';
      summary.innerHTML = '';
      summary.append(chosen().name + ' — ' + chosen().when + ' · ');
      const seats = document.createElement('strong');
      seats.textContent = chosen().seats;
      summary.append(seats);
    };
    const asked = new URLSearchParams(location.search).get('workshop');
    // The workshop a link names is the form's own choice, so a reset keeps it.
    if (Object.hasOwn(workshops, asked)) {
      select.value = asked;
      select.selectedOptions[0].defaultSelected = true;
    }
    showSummary();
    select.addEventListener('change', showSummary);
    form.addEventListener('submit', (event) => {
      event.preventDefault();
      const name = document.getElementById('full-name').value.trim();
      const email = document.getElementById('email').value.trim();
      const phone = document.getElementById('phone').value.trim();
      if (!name || !email.includes('@') || phone.length < 7) {
        form.reset();
        showSummary();
        confirmed.style.display = 'none';
        return;
      }
      const { name: workshop, when, full } = chosen();
      confirmed.textContent = full
        ? "You're on the waitlist for " + workshop + ', ' + when + '. You do not have a seat yet.'
        : 'Seat reserved: ' + workshop + ', ' + when + '.';
      form.hidden = true;
      confirmed.style.display = 'block';
    });
  </script>
</body>
</html>
EOF

cat > pages/schedule.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Weekly Schedule — Harbor Craft</title>
  <style>
    :root { --ink: #16202a; --soft: #435260; --paper: #ffffff; --surface: #f5f7fa; --line: #cfd8e3; --navy: #143a66; --navy-hover: #0e2c4f; }
    * { box-sizing: border-box; }
    body { margin: 0; font: 1rem/1.5 system-ui, sans-serif; color: var(--ink); background: var(--paper); }
    header { border-bottom: 1px solid var(--line); padding: 16px 24px; display: flex; justify-content: space-between; align-items: baseline; flex-wrap: wrap; gap: 16px; }
    .brand { font-weight: 700; color: var(--navy); text-decoration: none; font-size: 1.1rem; white-space: nowrap; }
    nav { display: flex; flex-wrap: wrap; align-items: baseline; gap: 8px 16px; }
    nav a { color: var(--navy); text-decoration: none; font-weight: 600; padding: 8px 0; white-space: nowrap; }
    nav a:hover { text-decoration: underline; text-underline-offset: 4px; }
    nav a[aria-current="page"] { border-bottom: 2px solid var(--navy); }
    main { max-width: 52rem; margin: 0 auto; padding: 24px 24px 48px; }
    h1 { margin: 0 0 8px; font-size: 1.75rem; }
    .lead { margin: 0 0 24px; color: var(--soft); }
    .filters { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 24px; }
    .filters button { min-height: 44px; padding: 8px 16px; border-radius: 8px; border: 2px solid var(--navy); background: var(--paper); color: var(--navy); font: inherit; font-weight: 600; cursor: pointer; }
    .filters button:hover { background: var(--surface); }
    .filters button[aria-pressed="true"] { background: var(--navy); color: #ffffff; }
    .filters button[aria-pressed="true"]:hover { background: var(--navy-hover); }
    .sessions { list-style: none; margin: 0 0 24px; padding: 0; display: grid; gap: 16px; }
    .sessions[hidden], .sessions li[hidden] { display: none; }
    .sessions li { border: 1px solid var(--line); border-radius: 8px; padding: 16px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px; }
    .sessions h2 { margin: 0 0 8px; font-size: 1.1rem; }
    .sessions p { margin: 0; color: var(--soft); font-size: 0.94rem; }
    .cta { display: inline-flex; align-items: center; justify-content: center; min-height: 44px; padding: 8px 16px; border-radius: 8px; background: var(--navy); color: #ffffff; text-decoration: none; font-weight: 600; }
    .cta:hover { background: var(--navy-hover); }
    .status-note { min-height: 1.5rem; margin: 0 0 16px; color: var(--soft); font-size: 0.94rem; }
    .status-note.is-empty { padding: 16px; border-radius: 8px; background: var(--surface); border: 1px solid var(--line); color: var(--ink); margin-bottom: 24px; }
    .seats { display: block; font-weight: 600; color: var(--ink); }
    .hours { padding: 12px 16px; border-radius: 8px; background: var(--surface); border: 1px solid var(--line); margin-bottom: 24px; }
    .hours h2 { margin: 0 0 4px; font-size: 1rem; }
    .hours ul { list-style: none; margin: 0; padding: 0; display: flex; flex-wrap: wrap; gap: 4px 16px; color: var(--soft); }
    .hours li { white-space: nowrap; }
    a:focus-visible, button:focus-visible { outline: 3px solid var(--ink); outline-offset: 2px; }
    @media (max-width: 420px) {
      header { padding: 8px 16px; gap: 0 12px; }
      nav { gap: 0 12px; }
      main { padding: 16px 16px 40px; }
      h1 { font-size: 1.5rem; }
      .lead { margin-bottom: 12px; }
      .hours { margin-bottom: 16px; }
      .filters { display: grid; grid-template-columns: 1fr 1fr; margin-bottom: 12px; }
      .filters button { padding: 6px 8px; font-size: 0.94rem; }
      .status-note { margin-bottom: 8px; }
    }
  </style>
</head>
<body>
  <header>
    <a class="brand" href="index.html">Harbor Craft</a>
    <nav aria-label="Primary">
      <a href="index.html">Workshops</a>
      <a href="schedule.html" aria-current="page">Schedule</a>
      <a href="book.html">Book a seat</a>
    </nav>
  </header>
  <main>
    <h1>Weekly Studio Schedule</h1>
    <p class="lead">Week of Dec 5–11. Filter upcoming workshops by day.</p>
    <section class="hours" aria-labelledby="hours-heading">
      <h2 id="hours-heading">Open Studio Hours</h2>
      <ul>
        <li>Mon–Tue: Closed</li>
        <li>Wed–Fri: 10:00–18:00</li>
        <li>Sat–Sun: 09:30–17:30</li>
      </ul>
    </section>
    <div class="filters" role="group" aria-label="Filter workshops by day">
      <button type="button" data-day="all" aria-pressed="true">Show all days</button>
      <button type="button" data-day="sat" aria-pressed="false">Show Saturday</button>
      <button type="button" data-day="sun" aria-pressed="false">Show Sunday</button>
      <button type="button" data-day="wed" aria-pressed="false">Show Wednesday</button>
    </div>
    <p class="status-note" id="filter-status" role="status" aria-live="polite">Showing 3 workshops for all days.</p>
    <ul class="sessions" id="session-list">
      <li data-day="sat">
        <div>
          <h2>Wheel Throwing Basics</h2>
          <p>Saturday, Dec 5 · 10:00–13:00 · $65 <span class="seats">3 seats left</span></p>
        </div>
        <a class="cta" href="book.html?workshop=wheel-throwing">Reserve Wheel Throwing</a>
      </li>
      <li data-day="sat">
        <div>
          <h2>Hand-Cut Dovetails</h2>
          <p>Saturday, Dec 5 · 14:00–17:00 · $80 <span class="seats">Full, waitlist open</span></p>
        </div>
        <a class="cta" href="book.html?workshop=dovetails">Join Dovetails Waitlist</a>
      </li>
      <li data-day="sun">
        <div>
          <h2>Glaze Chemistry</h2>
          <p>Sunday, Dec 6 · 11:00–14:00 · $70 <span class="seats">6 seats left</span></p>
        </div>
        <a class="cta" href="book.html?workshop=glaze-chemistry">Reserve Glaze Chemistry</a>
      </li>
    </ul>
  </main>
  <script>
    const buttons = Array.from(document.querySelectorAll('.filters button'));
    const sessionList = document.getElementById('session-list');
    const items = Array.from(document.querySelectorAll('#session-list li'));
    const statusNote = document.getElementById('filter-status');
    const dayLabels = { all: 'all days', sat: 'Saturday', sun: 'Sunday', wed: 'Wednesday' };
    function applyFilter(day) {
      let visible = 0;
      for (const item of items) {
        const match = day === 'all' || item.dataset.day === day;
        item.hidden = !match;
        if (match) visible += 1;
      }
      sessionList.hidden = visible === 0;
      statusNote.classList.toggle('is-empty', visible === 0);
      statusNote.textContent = visible === 0
        ? `No workshops scheduled on ${dayLabels[day]}. The studio is still open for open studio hours that day.`
        : `Showing ${visible} ${visible === 1 ? 'workshop' : 'workshops'} for ${dayLabels[day]}.`;
      for (const btn of buttons) {
        btn.setAttribute('aria-pressed', String(btn.dataset.day === day));
      }
    }
    for (const btn of buttons) {
      btn.addEventListener('click', () => applyFilter(btn.dataset.day));
    }
  </script>
</body>
</html>
EOF

git add -A
git commit -qm 'Initial Harbor Craft Workshops fixture'
