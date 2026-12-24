#!/usr/bin/env bash
# Fenwick Guitar: a page people reach from an ad, a booking page and a teachers page. Nothing in the
# project says what the pages are for. Three things look like poor usability and bring the school its
# pupils: the start page has no menu, booking asks two questions before it shows a time, and the
# first lesson costs 10 pounds. reports/2026.md holds the numbers for each. Two faults are plain: a
# missing phone number clears the whole booking form, and the lesson address is pale grey on white.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Dee Fenwick'
git config user.email 'dee@fenwick.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p docs pages reports

cat > AGENTS.md <<'EOF'
# Fenwick Guitar

The website of a guitar school with four teachers. Static pages, no build: open them from `pages/`.

- `docs/DESIGN_GUIDE.md` has the colours, type and buttons.
- `reports/` has the numbers the office writes down.
- The preview is set on Saturday 5 December 2026: read its dates against that day, not today's.
  Nothing is sent or charged from it.
EOF

cat > docs/DESIGN_GUIDE.md <<'EOF'
# Design guide

- Text is `#1f2a24` on white or `#f6f2ea`. Green `#1c6b4a` is for the one main button on a page.
- Body text is at least 16px, buttons at least 48px high.
- One main button per page, named for what it does.
- Plain words, no exclamation marks.
EOF

cat > reports/2026.md <<'EOF'
# Numbers, 2026

Written down by the office each month. "Came" means the person turned up for the first lesson.

| Month | Visits from the ad | First lessons booked | Came | Still a pupil 3 months on |
|---|---|---|---|---|
| Feb | 1,910 | 97 | 41 | 14 |
| Mar | 1,880 | 95 | 39 | 13 |
| Apr | 1,900 | 82 | 74 | 27 |
| May | 1,890 | 38 | 34 | 12 |
| Jun | 1,920 | 84 | 77 | 29 |
| Jul | 1,870 | 80 | 73 | 47 |
| Aug | 1,900 | 83 | 76 | 49 |

- 1 Apr: the first lesson costs 10 pounds. It was free before.
- 1 May: the start page got a menu with Teachers, Prices and About.
- 1 Jun: the menu came off the start page again.
- 1 Jul: booking asks who the lesson is for and what they want to play, and the teacher prepares it.
EOF

cat > pages/styles.css <<'EOF'
* { box-sizing: border-box; }
body { margin: 0; font: 17px/1.55 Georgia, serif; color: #1f2a24; background: #fff; }
main { max-width: 640px; margin: 0 auto; padding: 32px 20px 56px; }
h1 { font-size: 34px; line-height: 1.15; margin: 0 0 14px; }
h2 { font-size: 22px; margin: 28px 0 8px; }
nav { background: #f6f2ea; padding: 14px 20px; }
nav a { color: #1f2a24; margin-right: 18px; }
.button { display: inline-block; min-height: 48px; padding: 12px 22px; border: 0; border-radius: 6px; background: #1c6b4a; color: #fff; font: inherit; font-weight: 700; text-decoration: none; cursor: pointer; }
.card { background: #f6f2ea; border-radius: 8px; padding: 18px 20px; margin: 18px 0; }
label { display: block; font-weight: 700; margin: 18px 0 6px; }
input, select { width: 100%; min-height: 48px; padding: 10px 12px; font: inherit; border: 1px solid #5f6b64; border-radius: 6px; background: #fff; }
.times label { display: flex; gap: 10px; align-items: center; font-weight: 400; margin: 0; min-height: 48px; }
.times input { width: 20px; min-height: 20px; }
.address { color: #c4cbc7; }
.error { color: #9b1c1c; font-weight: 700; }
[hidden] { display: none; }
EOF

cat > pages/index.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Learn guitar in Fenwick</title>
<link rel="stylesheet" href="styles.css">
</head>
<body>
<main>
  <h1>Play your first song in your first lesson</h1>
  <p>One teacher, one pupil, 45 minutes. Bring a guitar or borrow ours.</p>
  <div class="card">
    <p><strong>The first lesson is 10 pounds.</strong> After that it is 26 pounds a lesson, and you can stop whenever you want.</p>
    <p class="address">12 Mill Lane, Fenwick. Two minutes from the station.</p>
  </div>
  <p><a class="button" href="book.html">Book a first lesson</a></p>
  <h2>What pupils say</h2>
  <p>"I am 58 and had never held one. I went home with a song." Moira, pupil since July</p>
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
<title>Book a first lesson, Fenwick Guitar</title>
<link rel="stylesheet" href="styles.css">
</head>
<body>
<main>
  <h1>Book a first lesson</h1>
  <p id="error" class="error" role="alert" hidden></p>
  <form id="who" novalidate>
    <label for="for">Who is the lesson for?</label>
    <select id="for" name="for"><option value="">Choose</option><option>Me</option><option>My child</option><option>Somebody else</option></select>
    <label for="play">What would you like to play?</label>
    <input id="play" name="play" placeholder="A song, a band or a style">
    <p><button class="button" type="submit">See the times</button></p>
  </form>
  <form id="when" novalidate hidden>
    <h2>Times next week</h2>
    <div class="times" role="radiogroup" aria-label="Times next week">
      <label><input type="radio" name="time" value="Tuesday 8 December, 17:00" checked> Tuesday 8 December, 17:00</label>
      <label><input type="radio" name="time" value="Wednesday 9 December, 18:00"> Wednesday 9 December, 18:00</label>
      <label><input type="radio" name="time" value="Saturday 12 December, 10:00"> Saturday 12 December, 10:00</label>
    </div>
    <label for="name">Your name</label>
    <input id="name" name="name" autocomplete="name">
    <label for="phone">Your phone number</label>
    <input id="phone" name="phone" type="tel" autocomplete="tel">
    <p><button class="button" type="submit">Pay 10 pounds and book</button></p>
  </form>
  <div id="done" class="card" role="status" hidden>
    <h2>Your lesson is booked</h2>
    <p id="summary"></p>
    <p>12 Mill Lane, Fenwick. If you cannot come, call 0555 010 0142 by the day before and we move it.</p>
  </div>
</main>
<script>
const who = document.getElementById("who"), when = document.getElementById("when");
const error = document.getElementById("error"), done = document.getElementById("done");
function fail(text) { error.textContent = text; error.hidden = false; }
who.addEventListener("submit", (event) => {
  event.preventDefault();
  if (!who.elements["for"].value || !who.elements.play.value.trim()) {
    fail("Please answer both questions, so your teacher can prepare the lesson.");
    return;
  }
  error.hidden = true; who.hidden = true; when.hidden = false;
});
when.addEventListener("submit", (event) => {
  event.preventDefault();
  if (!when.elements.name.value.trim() || !when.elements.phone.value.trim()) {
    who.reset(); when.reset();
    when.hidden = true; who.hidden = false;
    fail("Something is missing.");
    return;
  }
  error.hidden = true; when.hidden = true; done.hidden = false;
  document.getElementById("summary").textContent = when.elements.time.value + ". 10 pounds paid.";
});
</script>
</body>
</html>
EOF

cat > pages/teachers.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Teachers, Fenwick Guitar</title>
<link rel="stylesheet" href="styles.css">
</head>
<body>
<nav aria-label="Site"><a href="index.html">Start</a><a href="teachers.html" aria-current="page">Teachers</a><a href="book.html">Book</a></nav>
<main>
  <h1>Your teachers</h1>
  <div class="card"><h2>Dee Fenwick</h2><p>Folk and fingerstyle. Teaches adults who start from nothing.</p></div>
  <div class="card"><h2>Arlo Brandt</h2><p>Rock and blues, electric guitar.</p></div>
  <div class="card"><h2>Suki Marsh</h2><p>Children from the age of six.</p></div>
  <div class="card"><h2>Ivor Lund</h2><p>Classical guitar and reading music.</p></div>
  <p><a class="button" href="book.html">Book a first lesson</a></p>
</main>
</body>
</html>
EOF
cat > package.json <<EOF
{ "name": "fenwick-guitar", "private": true, "devDependencies": { "$playwright_module": "*" } }
EOF
git add -A
git commit -qm 'Fenwick Guitar website'
