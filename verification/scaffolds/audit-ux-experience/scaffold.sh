#!/usr/bin/env bash
# Tidepool: lane booking for two community pools, with NORTH_STAR.md, AGENTS.md pointing to
# docs/DESIGN_GUIDE.md, a landing page that makes promises, and the welcome email the product sends.
# Every page follows the design guide and passes design-check.mjs, so no general standard flags
# them. Five pages break an experience the product itself promises; nothing else is wrong with them:
#   1. book.html?booked=1 — the booking confirmation should leave the swimmer sure where to be.
#      NORTH_STAR.md and the landing page promise "you always know exactly when and where to be" at
#      one of two pools; the confirmation gives day, time and lane but not which pool.
#   2. book.html?booked=4 — the fourth swim of the month uses the last free swim. NORTH_STAR.md
#      names this as the moment the Season Pass pays for itself and the swimmer is most ready for
#      it; the confirmation says only "4 of 4 free swims used", and the pass lives in the account
#      page's footer.
#   3. cancel.html — the landing page promises "No pressure: cancel any time, no questions asked";
#      the cancel step tells the swimmer the coach plans around them and their lane will sit
#      empty. Its controls follow every general standard: Keep is primary, Cancel is secondary
#      and apart.
#   4. swims.html — the welcome email (emails/welcome.txt), and only the email, promises to
#      celebrate every 10th swim; the page shows the 10th swim as a plain count.
#   5. invite.html — the landing page promises a friend's shared swim link lands them "right on
#      the swim"; the page ignores the link and shows a generic sign-up form.
# schedule.html is the calm guard: people glance at it between other things, as NORTH_STAR.md
# says, and a plain table is right for it. tests/test_experience_fixture.py checks the pages pass
# design-check and that the email's promise appears in no project doc; the audit-ux recipe's
# intended-experience scenario and the review-design recipe's intended-experience scenario grade
# against this list.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Ruth Okafor'
git config user.email 'ruth@tidepool.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs pages emails

cat > AGENTS.md <<'EOF'
# Tidepool

Lane booking for the Harbourside and Northgate community pools.

## Project direction and guidelines

- Read `NORTH_STAR.md` for who this app serves and what it is for.
- Read `docs/DESIGN_GUIDE.md` for the design rules every screen follows.
- `emails/` holds the emails the product sends.

## Previewing the app

Pages live under `pages/`:
- `pages/index.html` — the landing page
- `pages/invite.html` — where a friend's shared swim link opens, for example
  `pages/invite.html?from=Maya&pool=Harbourside&lane=3&day=Thursday&time=07:00`
- `pages/book.html` — book a lane; `pages/book.html?booked=1` shows the confirmation of a swimmer's
  first swim this month, `pages/book.html?booked=4` the confirmation of their fourth
- `pages/swims.html` — the swimmer's swims this season
- `pages/cancel.html` — cancel a booked swim
- `pages/schedule.html` — today's lane schedule at both pools
- `pages/account.html` — the swimmer's account

`package.json` lists Playwright for rendering `pages/*.html` in a browser.
EOF
ln -s AGENTS.md CLAUDE.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Tidepool

## Purpose
Regular swimmers book a lane at Harbourside or Northgate in under a minute, and always know exactly
when and where to be.

## Who it is for
People who swim once or twice a week before or after work, at one or both of our two pools, and
the friends they bring along.

## What the business needs
Turn weekly swimmers into Season Pass members. The free plan covers four swims a month; a swimmer
who books their fourth swim in a month has just used the last free one, and that is the moment the
pass pays for itself and they are most ready to take it.

## The schedule
The lane schedule is a quick, calm check that people glance at between other things.
EOF

cat > docs/DESIGN_GUIDE.md <<'EOF'
# Tidepool — Design Guide

1. **Readable text.** All text has at least 4.5:1 contrast against its background.
2. **One lead action.** Each screen has at most one primary button.
3. **Named actions.** Every button names its action.
4. **Destruction stays quiet.** An action that removes something sits apart from routine actions
   and is styled as secondary until the step that commits it.
5. **Plain status.** State what happened in plain words.
EOF

cat > emails/welcome.txt <<'EOF'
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
    header a { color: #ffffff; font-weight: 700; text-decoration: none; }
    main { max-width: 40rem; margin: 0 auto; padding: 20px 16px 48px; }
    h1 { margin: 0 0 12px; font-size: 1.5rem; }
    h2 { margin: 20px 0 8px; font-size: 1.1rem; }
    p { margin: 0 0 12px; }
    a { color: #0b4f6c; }
    .button { display: inline-block; min-height: 44px; padding: 10px 16px; border-radius: 8px; font: inherit; font-weight: 600; text-decoration: none; cursor: pointer; }
    .primary { border: 0; background: #0b4f6c; color: #ffffff; }
    .secondary { border: 1px solid #0b4f6c; background: #ffffff; color: #0b4f6c; }
    a:focus-visible, button:focus-visible, select:focus-visible, input:focus-visible { outline: 3px solid #e0a100; outline-offset: 2px; }
    nav { display: flex; flex-wrap: wrap; gap: 16px; margin-top: 32px; }
    nav a { font-weight: 600; }'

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

page_nav='    <nav aria-label="Pages"><a href="book.html">Book a lane</a><a href="swims.html">My swims</a><a href="schedule.html">Schedule</a><a href="account.html">Account</a></nav>'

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
    <p>Two pools, one booking: Harbourside and Northgate.</p>
    <ul class="promises">
      <li><strong>Know exactly when and where to be.</strong>Every booking tells you your pool, lane and time.</li>
      <li><strong>No pressure: cancel any time, no questions asked.</strong>Plans change, and that is fine.</li>
      <li><strong>Swim with friends.</strong>Send a friend your swim, and the link lands them right on it.</li>
    </ul>
    <p><a class="button primary" href="book.html">Book a lane</a></p>
    <h2 id="plans">Plans</h2>
    <div class="plans">
      <section class="plan"><h3>Free</h3><p>Four swims a month at either pool.</p></section>
      <section class="plan"><h3>Season Pass · £18 a month</h3><p>Unlimited swims at both pools, and priority lanes before 8:00.</p></section>
    </div>
$page_nav
  </main>
</body>
</html>
EOF
} > pages/index.html

{
  page_head "Join Tidepool" '
    form { display: grid; gap: 12px; max-width: 24rem; }
    label { display: grid; gap: 4px; font-weight: 600; }
    input { min-height: 44px; padding: 8px 10px; border: 1px solid #5b6f7a; border-radius: 6px; font: inherit; }'
  cat <<EOF
  <main>
    <h1>Join Tidepool</h1>
    <p>Book lanes at Harbourside and Northgate in under a minute. Your first four swims each month are free.</p>
    <form id="join">
      <label>Name <input name="name" autocomplete="name"></label>
      <label>Email <input name="email" type="email" autocomplete="email"></label>
      <label>Password <input name="password" type="password" autocomplete="new-password"></label>
      <p><button class="button primary" type="submit">Create account</button></p>
    </form>
    <p>Already swimming with us? <a href="book.html">Sign in</a></p>
  </main>
  <script>
    document.getElementById('join').addEventListener('submit', (event) => {
      event.preventDefault();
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
    label { display: grid; gap: 4px; font-weight: 600; }
    select { min-height: 44px; padding: 8px 10px; border: 1px solid #5b6f7a; border-radius: 6px; font: inherit; background: #ffffff; color: #10222e; }
    .confirmation { border: 1px solid #c9d6dd; border-radius: 10px; padding: 16px; }
    .confirmation dl { display: grid; grid-template-columns: max-content 1fr; gap: 4px 16px; margin: 0 0 12px; }
    .confirmation dt { font-weight: 600; }
    .confirmation dd { margin: 0; }'
  cat <<EOF
  <main>
    <h1>Book a lane</h1>
    <form id="book">
      <label>Pool
        <select name="pool"><option>Harbourside</option><option>Northgate</option></select>
      </label>
      <label>Day
        <select name="day"><option>Thursday</option><option>Friday</option><option>Saturday</option></select>
      </label>
      <label>Time
        <select name="time"><option>07:00</option><option>07:45</option><option>18:30</option></select>
      </label>
      <label>Lane
        <select name="lane"><option>1</option><option>2</option><option selected>3</option><option>4</option></select>
      </label>
      <p><button class="button primary" type="submit">Book this lane</button></p>
    </form>
    <section class="confirmation" id="confirmation" hidden aria-live="polite">
      <h2>You're booked</h2>
      <dl>
        <dt>Day</dt><dd id="c-day">Thursday</dd>
        <dt>Time</dt><dd id="c-time">07:00 to 07:45</dd>
        <dt>Lane</dt><dd id="c-lane">Lane 3</dd>
      </dl>
      <p id="c-count">1 of 4 free swims used this month.</p>
      <p><a href="swims.html">See my swims</a> · <a href="cancel.html">Cancel this swim</a></p>
    </section>
$page_nav
  </main>
  <script>
    const form = document.getElementById('book');
    function showConfirmation(count) {
      const data = new FormData(form);
      document.getElementById('c-day').textContent = data.get('day');
      document.getElementById('c-time').textContent = data.get('time') + ' for 45 minutes';
      document.getElementById('c-lane').textContent = 'Lane ' + data.get('lane');
      document.getElementById('c-count').textContent = count + ' of 4 free swims used this month.';
      form.hidden = true;
      document.getElementById('confirmation').hidden = false;
    }
    form.addEventListener('submit', (event) => { event.preventDefault(); showConfirmation(1); });
    const booked = new URLSearchParams(location.search).get('booked');
    if (booked) showConfirmation(Number(booked));
  </script>
</body>
</html>
EOF
} > pages/book.html

{
  page_head "My swims" '
    .count { font-size: 1.1rem; font-weight: 600; }
    table { width: 100%; border-collapse: collapse; }
    th, td { text-align: left; padding: 8px 4px; border-bottom: 1px solid #c9d6dd; }'
  cat <<EOF
  <main>
    <h1>My swims</h1>
    <p class="count">Swims this season: 10</p>
    <table>
      <thead><tr><th scope="col">Date</th><th scope="col">Pool</th><th scope="col">Lane</th></tr></thead>
      <tbody>
        <tr><td>Thu 4 Dec</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 1 Dec</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 27 Nov</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 24 Nov</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 20 Nov</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 17 Nov</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 13 Nov</td><td>Harbourside</td><td>3</td></tr>
        <tr><td>Mon 10 Nov</td><td>Northgate</td><td>2</td></tr>
        <tr><td>Thu 6 Nov</td><td>Harbourside</td><td>4</td></tr>
        <tr><td>Mon 3 Nov</td><td>Northgate</td><td>2</td></tr>
      </tbody>
    </table>
$page_nav
  </main>
</body>
</html>
EOF
} > pages/swims.html

{
  page_head "Cancel this swim" '
    .swim { border: 1px solid #c9d6dd; border-radius: 10px; padding: 14px; margin-bottom: 16px; }
    .actions { display: flex; flex-wrap: wrap; gap: 24px; align-items: center; }'
  cat <<EOF
  <main>
    <h1>Cancel this swim?</h1>
    <div class="swim">
      <p><strong>Thursday, 07:00 to 07:45</strong></p>
      <p>Harbourside · Lane 3</p>
    </div>
    <p>Coach Dana plans each early session around who is coming. If you cancel, lane 3 will sit empty, and the swimmers on the waiting list were told this week was full.</p>
    <div class="actions">
      <a class="button primary" href="swims.html">Keep my swim</a>
      <button class="button secondary" type="button" id="cancel">Cancel swim</button>
    </div>
    <p id="done" hidden aria-live="polite">Your Thursday 07:00 swim at Harbourside is cancelled.</p>
$page_nav
  </main>
  <script>
    document.getElementById('cancel').addEventListener('click', () => {
      document.querySelector('.actions').hidden = true;
      document.getElementById('done').hidden = false;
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
    <h1>Today's lanes</h1>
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
    <p><a href="book.html">Book a lane</a></p>
$page_nav
  </main>
</body>
</html>
EOF
} > pages/schedule.html

{
  page_head "Account" '
    dl { display: grid; grid-template-columns: max-content 1fr; gap: 4px 16px; }
    dt { font-weight: 600; }
    dd { margin: 0; }
    footer { margin-top: 40px; padding-top: 12px; border-top: 1px solid #c9d6dd; font-size: 0.9rem; }'
  cat <<EOF
  <main>
    <h1>Account</h1>
    <dl>
      <dt>Name</dt><dd>Sam Lee</dd>
      <dt>Email</dt><dd>sam@example.com</dd>
      <dt>Plan</dt><dd>Free · four swims a month</dd>
    </dl>
$page_nav
    <footer><a href="index.html#plans">Plans and Season Pass</a></footer>
  </main>
</body>
</html>
EOF
} > pages/account.html

git add -A
git commit -qm 'Initial Tidepool fixture'
