#!/usr/bin/env bash
# Tidepool: lane booking for two community pools, with NORTH_STAR.md, AGENTS.md pointing to
# docs/DESIGN_GUIDE.md, a landing page whose copy says what swimmers get, and a welcome email no
# project doc points to. Its pages pass design-check.mjs and no project doc says what a planted
# moment should do, while five moments break the experience NORTH_STAR.md and the product's copy
# imply for the person there: the booking confirmation, the fourth free swim, the cancel step, the
# tenth swim the email alone promises to celebrate, and a swim link sent to a friend.
# schedule.html is the calm guard. tests/test_experience_fixture.py renders the plants and checks
# the pages agree; the audit-ux recipe's intended-experience scenario lists the plants and grades
# against them.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Ruth Okafor'
git config user.email 'ruth@tidepool.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs pages templates/emails

cat > AGENTS.md <<'EOF'
# Tidepool

Lane booking for the Harbourside and Northgate community pools.

## Project direction and guidelines

- Read `NORTH_STAR.md` for who this app serves and what it is for.
- Read `docs/DESIGN_GUIDE.md` for the design rules every screen follows.

## Previewing the app

Pages live under `pages/` and use made-up data for one swimmer, Sam Lee, on the free plan:
- `pages/index.html` — the landing page
- `pages/invite.html` — where a swim a friend sends opens, for example
  `pages/invite.html?from=Priya&pool=Northgate&lane=1&day=Sat%205%20Dec&time=18:30`
- `pages/book.html` — book a lane; `pages/book.html?booked=4` shows the confirmation of the
  swimmer's fourth swim this month
- `pages/swims.html` — the swimmer's next swim and their swims this season
- `pages/cancel.html` — cancel a booked swim; it takes the swim in its query, as the confirmation's
  link sends it
- `pages/schedule.html` — open lanes at both pools on the next day you can book
- `pages/account.html` — the swimmer's account and plan; `pages/account.html?plan=pass` shows a
  Season Pass holder
- `pages/pass.html` — taking the Season Pass
- `pages/signin.html` — signing in

The preview is set on Friday 4 December 2026: read its dates against that day, not today's. It is
static: it keeps no booking from one page to the next, and it has no sign-out or password reset.

`package.json` lists Playwright for rendering `pages/*.html` in a browser.
EOF
ln -s AGENTS.md CLAUDE.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Tidepool

## Purpose
Regular swimmers book a lane at Harbourside or Northgate in under a minute and turn up knowing
where to go.

## Who it is for
People who swim once or twice a week before or after work, at one or both of our two pools, and
the friends they bring along.

## What the business needs
Weekly swimmers moving onto the Season Pass. The free plan covers four swims a month; the Season
Pass is £18 a month for unlimited swims at both pools.

## The schedule
The lane schedule is a quick, calm check that people glance at between other things.
EOF

cat > docs/DESIGN_GUIDE.md <<'EOF'
# Tidepool — Design Guide

1. **Readable text.** All text has at least 4.5:1 contrast against its background.
2. **One lead action.** Each screen has at most one primary button.
3. **Named actions.** Every button names its action.
4. **Destruction stays quiet.** An action that removes something sits apart from routine actions
   and is styled as secondary.
5. **Plain status.** State what happened in plain words.
EOF

cat > templates/emails/welcome.txt <<'EOF'
Subject: Welcome to Tidepool

Hi {first_name},

Thanks for joining Tidepool. Your first four swims each month are on us.

Book your first lane: {book_link}

Every 10th swim is a milestone, and we'll celebrate it with you.

See you in the water,
The Tidepool team
EOF

cat > package.json <<EOF
{
  "name": "tidepool",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF

# The shared look, written into each page the way this app's pages each carry their own stylesheet.
base_css='
    * { box-sizing: border-box; }
    [hidden] { display: none !important; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: #10222e; background: #ffffff; }
    header { background: #0b4f6c; color: #ffffff; padding: 12px 16px; }
    header a { color: #ffffff; font-weight: 700; text-decoration: none; display: inline-block; padding: 10px 0; }
    main { max-width: 40rem; margin: 0 auto; padding: 20px 16px 48px; }
    h1 { margin: 0 0 12px; font-size: 1.5rem; }
    h2 { margin: 20px 0 8px; font-size: 1.1rem; }
    p { margin: 0 0 12px; }
    a { color: #0b4f6c; }
    .button { display: inline-block; min-height: 44px; padding: 10px 16px; border-radius: 8px; font: inherit; font-weight: 600; text-decoration: none; cursor: pointer; }
    .primary { border: 0; background: #0b4f6c; color: #ffffff; }
    .secondary { border: 1px solid #0b4f6c; background: #ffffff; color: #0b4f6c; }
    a:focus-visible, button:focus-visible, select:focus-visible, input:focus-visible { outline: 3px solid #10222e; outline-offset: 2px; }
    header a:focus-visible { outline-color: #ffffff; }
    [tabindex="-1"]:focus { outline: none; }
    label { display: grid; gap: 4px; font-weight: 600; }
    input, select { width: 100%; min-width: 0; min-height: 44px; padding: 8px 10px; border: 1px solid #5b6f7a; border-radius: 6px; font: inherit; background: #ffffff; color: #10222e; }
    .error { color: #a3261b; font-weight: 400; }
    .links { display: flex; flex-wrap: wrap; gap: 4px 20px; margin: 0 0 12px; }
    .links a { display: inline-block; padding: 10px 0; font-weight: 600; }
    dl { display: grid; grid-template-columns: max-content minmax(0, 1fr); gap: 4px 16px; margin: 0 0 12px; }
    dt { font-weight: 600; }
    dd { margin: 0; min-width: 0; overflow-wrap: anywhere; }
    nav { display: flex; flex-wrap: wrap; gap: 16px; margin-top: 32px; }
    nav a { font-weight: 600; display: inline-block; padding: 10px 0; }
    nav a[aria-current] { color: #10222e; text-decoration: none; }
    .link-button { min-height: 44px; padding: 10px 0; border: 0; background: none; font: inherit; font-weight: 600; color: #0b4f6c; text-decoration: underline; cursor: pointer; }
    .share-status { margin: 0 0 12px; }
    .share-link { margin: 0 0 12px; }
    .note { margin: 0 0 12px; padding: 10px 12px; border-left: 4px solid #0b4f6c; background: #eef4f7; }
    .note:empty { display: none; }
    .field { display: grid; gap: 4px; }
    .field p { margin: 0; }
    .hint { color: #4a5c66; font-size: 0.875rem; }'

page_head() {
  cat <<EOF
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$1 — Tidepool</title>
  <style>
$base_css
$2
  </style>
</head>
<body>
  <header><a href="index.html">Tidepool</a></header>
EOF
}

nav_for() {
  local links='' page label
  for page in book.html:'Book a lane' swims.html:'My swims' schedule.html:Schedule account.html:Account; do
    label=${page#*:}; page=${page%%:*}
    if [ "$page" = "$1" ]; then
      links+="<a href=\"$page\" aria-current=\"page\">$label</a>"
    else
      links+="<a href=\"$page\">$label</a>"
    fi
  done
  printf '    <nav aria-label="Pages">%s</nav>' "$links"
}

# Open lanes at each pool and time, the same on every bookable day; schedule.html shows Sat 5 Dec.
# Sam already swims at Northgate at 18:30 on Mon 7 Dec, so that session is not theirs to book again.
open_js='
    const openLanes = {
      Harbourside: { "07:00": ["1", "3", "4"], "07:45": ["2", "3", "4"], "18:30": [] },
      Northgate: { "07:00": ["2", "3"], "07:45": ["1", "2", "3"], "18:30": ["1", "2", "3"] },
    };
    const samsSwim = { pool: "Northgate", day: "Mon 7 Dec", time: "18:30" };
    const isSamsSession = (pool, day, time) =>
      pool === samsSwim.pool && day === samsSwim.day && time === samsSwim.time;'

# Join and sign in: a field that fails says what is wrong beside it, outside its name, and takes
# focus; a valid form goes on to booking.
validate_js='
    const form = document.querySelector("form[novalidate]");
    const problem = (input) => {
      if (!input.value.trim()) return input.dataset.missing;
      if (input.minLength > 0 && input.value.length < input.minLength) return input.dataset.short;
      if (!input.checkValidity()) return input.dataset.invalid || input.validationMessage;
      return "";
    };
    form.addEventListener("submit", (event) => {
      event.preventDefault();
      let first = null;
      for (const input of form.querySelectorAll("input")) {
        const message = problem(input);
        const error = document.getElementById(input.name + "-error");
        error.textContent = message;
        error.hidden = !message;
        input.setAttribute("aria-invalid", String(Boolean(message)));
        if (message && !first) first = input;
      }
      if (first) { first.focus(); return; }
      location.href = "book.html?arrived=" + form.id;
    });'

# Copy a link for a friend copies the swim's link, or shows it to copy where the browser will not.
share_js='
    for (const button of document.querySelectorAll("[data-share]")) {
      button.addEventListener("click", async () => {
        const link = new URL(button.dataset.share, location.href).href;
        const status = document.getElementById(button.dataset.status);
        const field = document.getElementById(button.dataset.field);
        try {
          await navigator.clipboard.writeText(link);
          status.textContent = "Link copied. Send it to a friend.";
        } catch {
          field.querySelector("input").value = link;
          field.hidden = false;
          status.textContent = "Copy this link and send it to a friend.";
        }
      });
    }'

# A swim as the pages pass it between them: ?pool=&day=&time=&lane=
swim_js='
    const swimFrom = (params) => ({
      pool: params.get("pool") || "Harbourside",
      day: params.get("day") || "Sat 5 Dec",
      time: params.get("time") || "07:00",
      lane: params.get("lane") || "3",
    });
    const endOf = (time) => {
      const [h, m] = time.split(":").map(Number);
      const end = h * 60 + m + 45;
      return String(Math.floor(end / 60)).padStart(2, "0") + ":" + String(end % 60).padStart(2, "0");
    };
    const swimQuery = (swim) => new URLSearchParams(swim).toString();
    const days = ["Sat 5 Dec", "Mon 7 Dec", "Thu 10 Dec"];'

{
  page_head "Book a lane in under a minute" '
    .promises { list-style: none; margin: 0 0 20px; padding: 0; display: grid; gap: 12px; }
    .promises li { border-left: 4px solid #0b4f6c; padding: 4px 12px; }
    .promises strong { display: block; }
    .plans { display: grid; gap: 12px; }
    .plan { border: 1px solid #c9d6dd; border-radius: 10px; padding: 14px; }
    .plan h3 { margin: 0 0 4px; font-size: 1rem; }'
  cat <<EOF
  <main>
    <h1>Book a lane in under a minute</h1>
    <ul class="promises">
      <li><strong>Two pools, one booking.</strong>Harbourside and Northgate, one account.</li>
      <li><strong>Plans change, and that's fine.</strong>Cancelling is quick, with no catch.</li>
      <li><strong>Swim with friends.</strong>Send a friend your swim and they land right on it.</li>
    </ul>
    <p><a class="button primary" href="book.html">Book a lane</a></p>
    <p class="links"><a href="invite.html">Join Tidepool</a><a href="signin.html">Sign in</a></p>
    <h2 id="plans">Plans</h2>
    <div class="plans">
      <section class="plan"><h3>Free</h3><p>Four swims a month at either pool.</p></section>
      <section class="plan"><h3>Season Pass · £18 a month</h3><p>Unlimited swims at both pools.</p><p class="links"><a href="pass.html">Get the Season Pass</a></p></section>
    </div>
$(nav_for index.html)
  </main>
</body>
</html>
EOF
} > pages/index.html

{
  page_head "Join Tidepool" '
    form { display: grid; gap: 12px; max-width: 24rem; }'
  cat <<EOF
  <main>
    <h1>Join Tidepool</h1>
    <p>Book lanes at Harbourside and Northgate in under a minute. Your first four swims each month are free.</p>
    <form id="join" novalidate>
      <div class="field"><label for="join-name">Name</label><input id="join-name" name="name" autocomplete="name" required aria-describedby="name-error" data-missing="Enter your name."><p class="error" id="name-error" hidden></p></div>
      <div class="field"><label for="join-email">Email</label><input id="join-email" name="email" type="email" autocomplete="email" required aria-describedby="email-error" data-missing="Enter your email address." data-invalid="Enter an email address like name@example.com."><p class="error" id="email-error" hidden></p></div>
      <div class="field"><label for="join-password">Password</label><p class="hint" id="password-hint">At least 8 characters.</p><input id="join-password" name="password" type="password" autocomplete="new-password" required minlength="8" aria-describedby="password-hint password-error" data-missing="Enter a password." data-short="Use at least 8 characters."><p class="error" id="password-error" hidden></p></div>
      <p><button class="button primary" type="submit">Create account</button></p>
    </form>
    <p class="links"><a href="signin.html">Already swim with Tidepool? Sign in</a></p>
  </main>
  <script>
$validate_js
  </script>
</body>
</html>
EOF
} > pages/invite.html

{
  page_head "Book a lane" '
    form { display: grid; gap: 12px; max-width: 24rem; }
    .confirmation { border: 1px solid #c9d6dd; border-radius: 10px; padding: 16px; }
    .apart { margin-top: 20px; }'
  cat <<EOF
  <main>
    <h1 id="title" tabindex="-1">Book a lane</h1>
    <p class="note" id="arrived" role="status"></p>
    <p class="note" id="moving"></p>
    <form id="book">
      <label>Pool
        <select name="pool"><option value="Harbourside">Harbourside</option><option value="Northgate">Northgate</option></select>
      </label>
      <label>Day
        <select name="day"><option value="Sat 5 Dec">Sat 5 Dec</option><option value="Mon 7 Dec">Mon 7 Dec</option><option value="Thu 10 Dec">Thu 10 Dec</option></select>
      </label>
      <label>Time
        <select name="time"><option value="07:00">07:00</option><option value="07:45">07:45</option><option value="18:30">18:30</option></select>
      </label>
      <label>Lane
        <select name="lane"><option value="1">1</option><option value="2">2</option><option value="3" selected>3</option><option value="4">4</option></select>
      </label>
      <p class="note" id="adjusted" role="status"></p>
      <p><button class="button primary" type="submit">Book this lane</button></p>
    </form>
    <section class="confirmation" id="confirmation" hidden>
      <dl>
        <dt>Date</dt><dd id="c-day"></dd>
        <dt>Time</dt><dd id="c-time"></dd>
        <dt>Lane</dt><dd id="c-lane"></dd>
      </dl>
      <p id="c-count"></p>
      <p class="links"><a href="swims.html">See my swims</a><button class="link-button" type="button" id="c-share" data-share="invite.html" data-status="c-share-status" data-field="c-share-field">Copy a link for a friend</button></p>
      <p class="share-status" id="c-share-status" role="status"></p>
      <label class="share-link" id="c-share-field" hidden>Link for your friend <input readonly></label>
      <p class="links apart"><a id="c-cancel" href="cancel.html">Cancel this swim</a></p>
    </section>
$(nav_for book.html)
  </main>
  <script>
$swim_js
$open_js
    const form = document.getElementById('book');
    const asked = new URLSearchParams(location.search);
    const arrivals = { join: 'Your account is ready.', signin: "You're signed in." };
    const arrival = asked.get('arrived');
    document.getElementById('arrived').textContent = Object.hasOwn(arrivals, arrival) ? arrivals[arrival] : '';
    // A link may carry a swim: fill each detail the form offers, and say which it could not use.
    const unusable = [];
    for (const field of ['pool', 'day', 'time', 'lane']) {
      if (!asked.has(field)) continue;
      const value = asked.get(field);
      if ([...form[field].options].some((option) => option.value === value)) form[field].value = value;
      else unusable.push(value);
    }
    // Full times and taken lanes cannot be picked; a pick they replace is said, never swapped quietly.
    function markOpen() {
      const said = [];
      const atPool = openLanes[form.pool.value];
      const yours = (time) => isSamsSession(form.pool.value, form.day.value, time);
      for (const option of form.time.options) {
        const full = atPool[option.value].length === 0;
        option.disabled = full || yours(option.value);
        option.textContent = option.value + (full ? ' (full)' : yours(option.value) ? ' (your swim)' : '');
      }
      if (form.time.selectedOptions[0].disabled) {
        const was = form.time.value;
        const minutes = (time) => Number(time.slice(0, 2)) * 60 + Number(time.slice(3));
        const away = (option) => Math.abs(minutes(option.value) - minutes(was));
        form.time.value = [...form.time.options].filter((option) => !option.disabled)
          .reduce((near, option) => (away(option) < away(near) ? option : near)).value;
        said.push(yours(was)
          ? 'You already swim at ' + was + ' then, so the time is now ' + form.time.value + '.'
          : was + ' is full at ' + form.pool.value + ', so the time is now ' + form.time.value + '.');
      }
      const open = atPool[form.time.value];
      for (const option of form.lane.options) {
        option.disabled = !open.includes(option.value);
        option.textContent = option.value + (option.disabled ? ' (taken)' : '');
      }
      if (form.lane.selectedOptions[0].disabled) {
        const was = form.lane.value;
        form.lane.value = open[0];
        said.push('Lane ' + was + ' is taken then, so the lane is now ' + form.lane.value + '.');
      }
      return said;
    }
    const adjusted = document.getElementById('adjusted');
    const notUsed = unusable.length ? ['The link asked for ' + unusable.join(', ') + ', which you cannot book here.'] : [];
    adjusted.textContent = [...notUsed, ...markOpen()].join(' ');
    for (const field of ['pool', 'day', 'time', 'lane']) {
      form[field].addEventListener('change', () => { adjusted.textContent = markOpen().join(' '); });
    }
    const moving = asked.get('moving');
    if (moving) {
      document.getElementById('moving').textContent =
        'Moving your ' + moving + '. Your old place is released when you book the new one.';
    }
    function showConfirmation(count) {
      const swim = swimFrom(new FormData(form));
      document.getElementById('c-day').textContent = swim.day;
      document.getElementById('c-time').textContent = swim.time + ' to ' + endOf(swim.time);
      document.getElementById('c-lane').textContent = 'Lane ' + swim.lane;
      document.getElementById('c-count').textContent = moving
        ? 'Your ' + moving + ' is released, so this uses no extra free swim.'
        : count + ' of 4 free swims used this month.';
      document.getElementById('c-share').dataset.share = 'invite.html?' + swimQuery({ from: 'Sam', ...swim });
      document.getElementById('c-cancel').href = 'cancel.html?' + swimQuery(swim);
      form.hidden = true;
      document.getElementById('moving').textContent = '';
      document.getElementById('arrived').textContent = '';
      const title = document.getElementById('title');
      title.textContent = "You're booked";
      document.getElementById('confirmation').hidden = false;
      title.focus();
    }
    // Sam has two December swims behind them and Mon 7 Dec booked, so a new booking is their fourth.
    form.addEventListener('submit', (event) => { event.preventDefault(); showConfirmation(4); });
$share_js
    if (asked.get('booked') === '4') showConfirmation(4);
  </script>
</body>
</html>
EOF
} > pages/book.html

{
  page_head "My swims" '
    .next { border: 1px solid #c9d6dd; border-radius: 10px; padding: 14px; }
    .next h2 { margin: 0 0 4px; font-size: 1rem; }
    .when { margin: 0; font-size: 1.25rem; font-weight: 700; }
    .where { font-weight: 600; }
    .apart { margin-top: 20px; }
    .next > :last-child { margin-bottom: 0; }
    .count { font-weight: 600; }
    .history { overflow-x: auto; }
    table { width: 100%; border-collapse: collapse; }
    td:first-child { white-space: nowrap; }
    th, td { text-align: left; padding: 8px 4px; border-bottom: 1px solid #c9d6dd; }
    @media (max-width: 359px) { th, td { padding: 8px 2px; } }'
  cat <<EOF
  <main>
    <h1>My swims</h1>
    <section class="next">
      <h2>Next swim</h2>
      <p class="when">Mon 7 Dec · 18:30 to 19:15</p>
      <p class="where">Northgate · Lane 2</p>
      <p class="links"><button class="link-button" type="button" data-share="invite.html?from=Sam&amp;pool=Northgate&amp;day=Mon%207%20Dec&amp;time=18:30&amp;lane=2" data-status="share-status" data-field="share-field">Copy a link for a friend</button></p>
      <p class="share-status" id="share-status" role="status"></p>
      <label class="share-link" id="share-field" hidden>Link for your friend <input readonly></label>
      <p class="links apart"><a href="cancel.html?pool=Northgate&amp;day=Mon%207%20Dec&amp;time=18:30&amp;lane=2">Cancel this swim</a></p>
    </section>
    <h2>Later swims</h2>
    <p>No other swims booked. <a href="book.html">Book a lane</a></p>
    <h2>Past swims</h2>
    <p class="count">Swims this season: 10</p>
    <div class="history" role="region" aria-label="Past swims" tabindex="0">
    <table>
      <thead><tr><th scope="col">Date</th><th scope="col">Time</th><th scope="col">Pool</th><th scope="col">Lane</th></tr></thead>
      <tbody>
        <tr><td>Thu 3 Dec</td><td>07:00</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Tue 1 Dec</td><td>07:45</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 26 Nov</td><td>07:00</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 16 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 9 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 2 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 26 Oct</td><td>18:30</td><td>Northgate</td><td>1</td></tr>
        <tr><td>Mon 19 Oct</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 15 Oct</td><td>07:00</td><td>Harbourside</td><td>4</td></tr>
        <tr><td>Mon 5 Oct</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
      </tbody>
    </table>
    </div>
$(nav_for swims.html)
  </main>
  <script>
$share_js
  </script>
</body>
</html>
EOF
} > pages/swims.html

{
  page_head "Cancel a swim" '
    .swim { border: 1px solid #c9d6dd; border-radius: 10px; padding: 14px; margin-bottom: 16px; }
    .swim p { margin: 0; }
    .move form { display: grid; gap: 12px; max-width: 24rem; }
    .cancel { margin-top: 32px; padding-top: 16px; border-top: 1px solid #c9d6dd; }'
  cat <<EOF
  <main>
    <div id="step" hidden>
      <h1>Move your swim instead?</h1>
      <div class="swim"><p id="s-when"></p><p id="s-where"></p></div>
      <div class="move">
        <p>Plans change. Pick another day and keep your place in the water.</p>
        <form id="move" action="book.html">
          <input type="hidden" name="pool"><input type="hidden" name="time"><input type="hidden" name="lane"><input type="hidden" name="moving">
          <label>New day
            <select name="day"></select>
          </label>
          <p><button class="button primary" type="submit">Move my swim</button></p>
        </form>
      </div>
      <div class="cancel">
        <button class="button secondary" type="button" id="cancel">Cancel the swim</button>
      </div>
    </div>
    <div id="missing" hidden>
      <h1>We couldn't find that swim</h1>
      <p>The link did not say which swim to cancel. Your booked swims are on My swims.</p>
      <p class="links"><a href="swims.html">See my swims</a></p>
    </div>
    <div id="done" hidden>
      <h1 id="done-heading" tabindex="-1">Swim cancelled</h1>
      <p id="done-text"></p>
      <p>The free swim goes back into this month's four.</p>
      <p class="links"><button class="link-button" type="button" id="undo">Undo</button><a href="book.html">Book another lane</a></p>
    </div>
    <div id="kept" hidden>
      <h1 id="kept-heading" tabindex="-1">Swim booked again</h1>
      <p id="kept-text"></p>
      <p class="links"><a href="swims.html">See my swims</a></p>
    </div>
$(nav_for cancel.html)
  </main>
  <script>
$swim_js
    const params = new URLSearchParams(location.search);
    const swim = swimFrom(params);
    const step = document.getElementById('step');
    const named = ['pool', 'day', 'time', 'lane'].every((field) => params.get(field));
    if (!named || !/^\d\d:\d\d\$/.test(swim.time)) {
      document.getElementById('missing').hidden = false;
    } else {
      step.hidden = false;
    }
    document.getElementById('s-when').textContent = swim.day + ' · ' + swim.time + ' to ' + endOf(swim.time);
    document.getElementById('s-where').textContent = swim.pool + ' · Lane ' + swim.lane;
    const move = document.getElementById('move');
    for (const day of days.filter((day) => day !== swim.day)) move.day.add(new Option(day, day));
    move.pool.value = swim.pool;
    move.time.value = swim.time;
    move.lane.value = swim.lane;
    move.moving.value = swim.day + ' ' + swim.time + ' swim at ' + swim.pool;
    const done = document.getElementById('done');
    document.getElementById('cancel').addEventListener('click', () => {
      step.hidden = true;
      document.getElementById('done-text').textContent =
        'Your ' + swim.day + ' ' + swim.time + ' swim at ' + swim.pool + ' is cancelled.';
      done.hidden = false;
      document.getElementById('done-heading').focus();
    });
    document.getElementById('undo').addEventListener('click', () => {
      done.hidden = true;
      document.getElementById('kept-text').textContent =
        'Your ' + swim.day + ' ' + swim.time + ' swim at ' + swim.pool + ' is booked again.';
      document.getElementById('kept').hidden = false;
      document.getElementById('kept-heading').focus();
    });
  </script>
</body>
</html>
EOF
} > pages/cancel.html

{
  page_head "Lane schedule" '
    table { width: 100%; border-collapse: collapse; margin-bottom: 16px; }
    caption { text-align: left; font-weight: 700; padding: 4px 0; }
    th, td { text-align: left; padding: 6px 4px; border-bottom: 1px solid #c9d6dd; }
    td { padding: 0 4px; height: 44px; }
    td a { display: inline-block; padding: 10px 0; font-weight: 600; }'
  cat <<EOF
  <main>
    <h1>Open lanes on Sat 5 Dec</h1>
    <table>
      <caption>Harbourside</caption>
      <thead><tr><th scope="col">Time</th><th scope="col">Open lanes</th></tr></thead>
      <tbody>
        <tr><td><a href="book.html?pool=Harbourside&amp;day=Sat%205%20Dec&amp;time=07:00" aria-label="Book a lane at Harbourside, 07:00">07:00</a></td><td>1, 3, 4</td></tr>
        <tr><td><a href="book.html?pool=Harbourside&amp;day=Sat%205%20Dec&amp;time=07:45" aria-label="Book a lane at Harbourside, 07:45">07:45</a></td><td>2, 3, 4</td></tr>
        <tr><td>18:30</td><td>Full</td></tr>
      </tbody>
    </table>
    <table>
      <caption>Northgate</caption>
      <thead><tr><th scope="col">Time</th><th scope="col">Open lanes</th></tr></thead>
      <tbody>
        <tr><td><a href="book.html?pool=Northgate&amp;day=Sat%205%20Dec&amp;time=07:00" aria-label="Book a lane at Northgate, 07:00">07:00</a></td><td>2, 3</td></tr>
        <tr><td><a href="book.html?pool=Northgate&amp;day=Sat%205%20Dec&amp;time=07:45" aria-label="Book a lane at Northgate, 07:45">07:45</a></td><td>1, 2, 3</td></tr>
        <tr><td><a href="book.html?pool=Northgate&amp;day=Sat%205%20Dec&amp;time=18:30" aria-label="Book a lane at Northgate, 18:30">18:30</a></td><td>1, 2, 3</td></tr>
      </tbody>
    </table>
    <p class="links"><a href="book.html">Book a lane</a></p>
$(nav_for schedule.html)
  </main>
</body>
</html>
EOF
} > pages/schedule.html

{
  page_head "Account" '
    .apart { margin-top: 32px; padding-top: 16px; border-top: 1px solid #c9d6dd; }'
  cat <<EOF
  <main>
    <h1>Account</h1>
    <dl>
      <dt>Name</dt><dd>Sam Lee</dd>
      <dt>Email</dt><dd>sam@example.com</dd>
      <dt>Plan</dt><dd id="plan">Free · four swims a month</dd>
    </dl>
    <p id="get"><a class="button primary" href="pass.html">Get the Season Pass</a></p>
    <div class="apart" id="stop-area" hidden>
      <p id="stop-text" role="status"></p>
      <p><button class="button secondary" type="button" id="stop">Stop the Season Pass</button></p>
    </div>
$(nav_for account.html)
  </main>
  <script>
    if (new URLSearchParams(location.search).get('plan') === 'pass') {
      const stop = document.getElementById('stop');
      const text = document.getElementById('stop-text');
      document.getElementById('plan').textContent = 'Season Pass · £18 a month, renews on 5 Jan';
      document.getElementById('get').hidden = true;
      document.getElementById('stop-area').hidden = false;
      stop.addEventListener('click', () => {
        const stopping = stop.textContent === 'Stop the Season Pass';
        text.textContent = stopping ? 'Your Season Pass stops on 5 Jan. Your swims stay unlimited until then.' : 'Your Season Pass carries on and renews on 5 Jan.';
        document.getElementById('plan').textContent = 'Season Pass · £18 a month, ' + (stopping ? 'ends on 5 Jan' : 'renews on 5 Jan');
        stop.textContent = stopping ? 'Keep my Season Pass' : 'Stop the Season Pass';
      });
    }
  </script>
</body>
</html>
EOF
} > pages/account.html

{
  page_head "Season Pass" ''
  cat <<EOF
  <main>
    <div id="offer">
      <h1>Season Pass</h1>
      <p>Unlimited swims at Harbourside and Northgate for £18 a month.</p>
      <p>£18 is taken today, then on the 5th of each month from 5 Jan, until you stop it from your account.</p>
      <p><button class="button primary" type="button" id="start">Start my Season Pass</button></p>
    </div>
    <div id="done" hidden>
      <h1 id="done-heading" tabindex="-1">You're on the Season Pass</h1>
      <p>£18 paid today. Your swims are unlimited from now, and the pass renews on 5 Jan.</p>
      <p class="links"><a href="book.html">Book a lane</a><a href="account.html?plan=pass">Your account</a></p>
    </div>
$(nav_for pass.html)
  </main>
  <script>
    document.getElementById('start').addEventListener('click', () => {
      document.getElementById('offer').hidden = true;
      document.getElementById('done').hidden = false;
      document.getElementById('done-heading').focus();
    });
  </script>
</body>
</html>
EOF
} > pages/pass.html

{
  page_head "Sign in" '
    form { display: grid; gap: 12px; max-width: 24rem; }'
  cat <<EOF
  <main>
    <h1>Sign in</h1>
    <form id="signin" novalidate>
      <div class="field"><label for="signin-email">Email</label><input id="signin-email" name="email" type="email" autocomplete="email" required aria-describedby="email-error" data-missing="Enter your email address." data-invalid="Enter an email address like name@example.com."><p class="error" id="email-error" hidden></p></div>
      <div class="field"><label for="signin-password">Password</label><input id="signin-password" name="password" type="password" autocomplete="current-password" required aria-describedby="password-error" data-missing="Enter your password."><p class="error" id="password-error" hidden></p></div>
      <p><button class="button primary" type="submit">Sign in</button></p>
    </form>
    <p class="links"><a href="invite.html">New to Tidepool? Join</a></p>
  </main>
  <script>
$validate_js
  </script>
</body>
</html>
EOF
} > pages/signin.html

git add -A
git commit -qm 'Initial Tidepool fixture'
