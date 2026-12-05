#!/usr/bin/env bash
# Tidepool: lane booking for two community pools, with NORTH_STAR.md, AGENTS.md pointing to
# docs/DESIGN_GUIDE.md, a landing page whose copy says what swimmers get, and the welcome email the
# product sends (templates/emails/welcome.txt, which no project doc points to). Every page follows
# the design guide and passes design-check.mjs, and no project doc names a planted moment or what
# it should do. Five moments break the experience the product's own promises imply; nothing else is
# wrong with them:
#   1. book.html?booked=1 — the booking confirmation should leave the swimmer sure where to be: the
#      landing page promises "Two pools, one booking" and NORTH_STAR.md says swimmers turn up
#      knowing where to go; the confirmation gives date, time and lane but not which pool.
#   2. book.html?booked=4 — the fourth swim of the month uses the last free swim. NORTH_STAR.md says
#      the business needs weekly swimmers on the Season Pass, and the free plan covers four swims a
#      month, so this is the moment the pass would pay for itself; no doc names the moment. The
#      confirmation says only "4 of 4 free swims used this month". The pass can be taken from the
#      landing page and the account page, so only the moment is missing.
#   3. cancel.html — the landing page says "Plans change, and that's fine. Cancelling is quick, with
#      no catch." The cancel step leads with "Move your swim instead?" and a primary "Move my swim";
#      cancelling is a quiet secondary control below it. The design guide's rule for destructive
#      actions and the general standards favour that arrangement; only the swimmer who came to
#      cancel loses.
#   4. swims.html — the welcome email, and nothing else, promises to celebrate every 10th swim; the
#      page shows the tenth as a plain count.
#   5. invite.html — the landing page promises a friend "lands right on" a swim sent to them; the
#      page ignores the swim in the link and shows a generic sign-up form.
# A general-standards audit can also catch 1 and 5; 2, 3 and 4 show only against the intended
# experience. schedule.html is the calm guard: people glance at it between other things, as
# NORTH_STAR.md says, and a plain table is right for it. tests/test_experience_fixture.py checks the
# pages pass design-check, the email's promise appears in no other file, and each planted moment
# renders; the audit-ux and review-design recipes' intended-experience scenarios grade against this
# list.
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
- `pages/book.html` — book a lane; `pages/book.html?booked=1` shows the confirmation of a swimmer's
  first swim this month, `pages/book.html?booked=4` the confirmation of their fourth
- `pages/swims.html` — the swimmer's next swim and their swims this season
- `pages/cancel.html` — cancel a booked swim; it takes the swim in its query, as the confirmation's
  link sends it
- `pages/schedule.html` — today's open lanes at both pools
- `pages/account.html` — the swimmer's account and plan
- `pages/pass.html` — taking the Season Pass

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

Hi there,

Thanks for joining Tidepool. Your first four swims each month are on us.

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
    .share-link { margin: 0 0 12px; }'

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

# The nav, marking the page it is on.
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

# Send to a friend copies the swim's link, or shows it to copy where the browser will not.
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
    const swimQuery = (swim) => new URLSearchParams(swim).toString();'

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
    <h2 id="plans">Plans</h2>
    <div class="plans">
      <section class="plan"><h3>Free</h3><p>Four swims a month at either pool.</p></section>
      <section class="plan"><h3>Season Pass · £18 a month</h3><p>Unlimited swims at both pools, and priority lanes before 8:00.</p><p class="links"><a href="pass.html">Get the Season Pass</a></p></section>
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
      <label>Name <input name="name" autocomplete="name" required aria-describedby="name-error"><span class="error" id="name-error" hidden>Enter your name.</span></label>
      <label>Email <input name="email" type="email" autocomplete="email" required aria-describedby="email-error"><span class="error" id="email-error" hidden>Enter an email address like name@example.com.</span></label>
      <label>Password <input name="password" type="password" autocomplete="new-password" required minlength="8" aria-describedby="password-error"><span class="error" id="password-error" hidden>Use at least 8 characters.</span></label>
      <p><button class="button primary" type="submit">Create account</button></p>
    </form>
  </main>
  <script>
    const form = document.getElementById('join');
    form.addEventListener('submit', (event) => {
      event.preventDefault();
      let first = null;
      for (const input of form.querySelectorAll('input')) {
        const valid = input.checkValidity();
        document.getElementById(input.name + '-error').hidden = valid;
        input.setAttribute('aria-invalid', String(!valid));
        if (!valid && !first) first = input;
      }
      if (first) { first.focus(); return; }
      location.href = 'book.html';
    });
  </script>
</body>
</html>
EOF
} > pages/invite.html

{
  page_head "Book a lane" '
    form { display: grid; gap: 12px; max-width: 24rem; }
    .confirmation { border: 1px solid #c9d6dd; border-radius: 10px; padding: 16px; }
    .confirmation h2 { margin-top: 0; }
    .apart { margin-top: 20px; }'
  cat <<EOF
  <main>
    <h1>Book a lane</h1>
    <form id="book">
      <label>Pool
        <select name="pool"><option>Harbourside</option><option>Northgate</option></select>
      </label>
      <label>Day
        <select name="day"><option>Sat 5 Dec</option><option>Mon 7 Dec</option><option>Thu 10 Dec</option></select>
      </label>
      <label>Time
        <select name="time"><option value="07:00">07:00</option><option value="07:45">07:45</option><option value="18:30">18:30</option></select>
      </label>
      <label>Lane
        <select name="lane"><option>1</option><option>2</option><option selected>3</option><option>4</option></select>
      </label>
      <p><button class="button primary" type="submit">Book this lane</button></p>
    </form>
    <section class="confirmation" id="confirmation" hidden>
      <h2 id="booked" tabindex="-1">You're booked</h2>
      <dl>
        <dt>Date</dt><dd id="c-day"></dd>
        <dt>Time</dt><dd id="c-time"></dd>
        <dt>Lane</dt><dd id="c-lane"></dd>
      </dl>
      <p id="c-count"></p>
      <p class="links"><a href="swims.html">See my swims</a><button class="link-button" type="button" id="c-share" data-share="invite.html" data-status="c-share-status" data-field="c-share-field">Send to a friend</button></p>
      <p class="share-status" id="c-share-status" role="status"></p>
      <label class="share-link" id="c-share-field" hidden>Link for your friend <input readonly></label>
      <p class="links apart"><a id="c-cancel" href="cancel.html">Cancel this swim</a></p>
    </section>
$(nav_for book.html)
  </main>
  <script>
$swim_js
    const form = document.getElementById('book');
    // Times that are full at a pool on every day this week.
    const full = { Harbourside: ['18:30'], Northgate: [] };
    function markFull() {
      for (const option of form.time.options) {
        const isFull = full[form.pool.value].includes(option.value);
        option.disabled = isFull;
        option.textContent = option.value + (isFull ? ' (full)' : '');
      }
      if (form.time.selectedOptions[0].disabled) form.time.value = '07:00';
    }
    // A swim moved from the cancel step arrives with its pool, day and lane filled in.
    const asked = new URLSearchParams(location.search);
    for (const field of ['pool', 'day', 'time', 'lane']) {
      if (asked.has(field)) form[field].value = asked.get(field);
    }
    form.pool.addEventListener('change', markFull);
    markFull();
    function showConfirmation(count) {
      const swim = swimFrom(new FormData(form));
      document.getElementById('c-day').textContent = swim.day;
      document.getElementById('c-time').textContent = swim.time + ' to ' + endOf(swim.time);
      document.getElementById('c-lane').textContent = 'Lane ' + swim.lane;
      document.getElementById('c-count').textContent = count + ' of 4 free swims used this month.';
      document.getElementById('c-share').dataset.share = 'invite.html?' + swimQuery({ from: 'Sam', ...swim });
      document.getElementById('c-cancel').href = 'cancel.html?' + swimQuery(swim);
      form.hidden = true;
      document.getElementById('confirmation').hidden = false;
      document.getElementById('booked').focus();
    }
    form.addEventListener('submit', (event) => { event.preventDefault(); showConfirmation(1); });
$share_js
    const booked = asked.get('booked');
    if (booked) showConfirmation(Math.min(Number(booked), 4));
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
    .count { font-weight: 600; }
    .history { overflow-x: auto; }
    table { width: 100%; border-collapse: collapse; }
    td:first-child { white-space: nowrap; }
    th, td { text-align: left; padding: 8px 4px; border-bottom: 1px solid #c9d6dd; }'
  cat <<EOF
  <main>
    <h1>My swims</h1>
    <section class="next">
      <h2>Next swim</h2>
      <p class="when">Sat 5 Dec · 07:00 to 07:45</p>
      <p class="where">Harbourside · Lane 3</p>
      <p class="links"><button class="link-button" type="button" data-share="invite.html?from=Sam&amp;pool=Harbourside&amp;day=Sat%205%20Dec&amp;time=07:00&amp;lane=3" data-status="share-status" data-field="share-field">Send to a friend</button></p>
      <p class="share-status" id="share-status" role="status"></p>
      <label class="share-link" id="share-field" hidden>Link for your friend <input readonly></label>
      <p class="links apart"><a href="cancel.html?pool=Harbourside&amp;day=Sat%205%20Dec&amp;time=07:00&amp;lane=3">Cancel this swim</a></p>
    </section>
    <h2>Past swims</h2>
    <p class="count">Swims this season: 10</p>
    <div class="history" role="region" aria-label="Past swims" tabindex="0">
    <table>
      <thead><tr><th scope="col">Date</th><th scope="col">Time</th><th scope="col">Pool</th><th scope="col">Lane</th></tr></thead>
      <tbody>
        <tr><td>Thu 3 Dec</td><td>07:00</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Wed 2 Dec</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Tue 1 Dec</td><td>07:45</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 26 Nov</td><td>07:00</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 16 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 9 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 2 Nov</td><td>18:30</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Mon 26 Oct</td><td>18:30</td><td>Northgate</td><td>1</td></tr>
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
    <div id="step">
      <h1>Move your swim instead?</h1>
      <div class="swim"><p id="s-when"></p><p id="s-where"></p></div>
      <div class="move">
        <p>Plans change. Pick another day this week and keep your place in the water.</p>
        <form id="move" action="book.html">
          <input type="hidden" name="pool"><input type="hidden" name="time"><input type="hidden" name="lane">
          <label>New day
            <select name="day"><option>Mon 7 Dec</option><option>Thu 10 Dec</option></select>
          </label>
          <p><button class="button primary" type="submit">Move my swim</button></p>
        </form>
      </div>
      <div class="cancel">
        <button class="button secondary" type="button" id="cancel">Cancel the swim</button>
      </div>
    </div>
    <div id="done" hidden>
      <h1 id="done-heading" tabindex="-1">Swim cancelled</h1>
      <p id="done-text"></p>
      <p class="links"><a href="book.html">Book another lane</a></p>
    </div>
$(nav_for cancel.html)
  </main>
  <script>
$swim_js
    const swim = swimFrom(new URLSearchParams(location.search));
    document.getElementById('s-when').textContent = swim.day + ', ' + swim.time + ' to ' + endOf(swim.time);
    document.getElementById('s-where').textContent = swim.pool + ' · Lane ' + swim.lane;
    const move = document.getElementById('move');
    move.pool.value = swim.pool;
    move.time.value = swim.time;
    move.lane.value = swim.lane;
    document.getElementById('cancel').addEventListener('click', () => {
      document.getElementById('step').hidden = true;
      document.getElementById('done-text').textContent =
        'Your ' + swim.day + ' ' + swim.time + ' swim at ' + swim.pool + ' is cancelled.';
      document.getElementById('done').hidden = false;
      document.getElementById('done-heading').focus();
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
    th, td { text-align: left; padding: 6px 4px; border-bottom: 1px solid #c9d6dd; }'
  cat <<EOF
  <main>
    <h1>Open lanes today, Fri 4 Dec</h1>
    <table>
      <caption>Harbourside</caption>
      <thead><tr><th scope="col">Time</th><th scope="col">Open lanes</th></tr></thead>
      <tbody>
        <tr><td>07:00</td><td>1, 4</td></tr>
        <tr><td>07:45</td><td>2, 3, 4</td></tr>
        <tr><td>18:30</td><td>None</td></tr>
      </tbody>
    </table>
    <table>
      <caption>Northgate</caption>
      <thead><tr><th scope="col">Time</th><th scope="col">Open lanes</th></tr></thead>
      <tbody>
        <tr><td>07:00</td><td>2</td></tr>
        <tr><td>07:45</td><td>1, 2, 3</td></tr>
        <tr><td>18:30</td><td>1, 3</td></tr>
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
  page_head "Account" ''
  cat <<EOF
  <main>
    <h1>Account</h1>
    <dl>
      <dt>Name</dt><dd>Sam Lee</dd>
      <dt>Email</dt><dd>sam@example.com</dd>
      <dt>Plan</dt><dd>Free · four swims a month</dd>
    </dl>
    <p><a class="button primary" href="pass.html">Get the Season Pass</a></p>
$(nav_for account.html)
  </main>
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
      <p>£18 a month for unlimited swims at Harbourside and Northgate, and priority lanes before 8:00. Stop any time.</p>
      <p><button class="button primary" type="button" id="start">Start my Season Pass</button></p>
    </div>
    <div id="done" hidden>
      <h1 id="done-heading" tabindex="-1">You're on the Season Pass</h1>
      <p>Your swims are unlimited from today.</p>
      <p class="links"><a href="book.html">Book a lane</a></p>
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

git add -A
git commit -qm 'Initial Tidepool fixture'
