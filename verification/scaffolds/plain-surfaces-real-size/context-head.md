# Moorline

Moorline is the booking app of a members' sailing club on a tidal river. Members book berths and
moorings for their boats, join the waitlist for a permanent berth, book the crane for lift-out and
pay their fees. The harbourmaster and two dock volunteers run the day-to-day from the same app,
and the berth assistant drafts replies to the booking requests members send by email.

About 640 members, 180 berths, 40 swinging moorings and two visitor berths at the fuel dock. Most
members use the app on a phone, often on the pontoon with one hand on a mooring line.

## Commands

Run everything from the repository root with the virtual environment active.

| Task | Command |
|---|---|
| Set up | `python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt` |
| Run the app locally | `flask --app moorline.web run --debug` (serves on port 5000) |
| Tests | `python3 -m unittest discover -s tests` |
| One test file | `python3 -m unittest tests.test_bookings` |
| Lint | `ruff check .` |
| Format | `ruff format .` |
| Apply migrations | `python3 -m moorline.db migrate` |
| New migration | `python3 -m moorline.db new "<what it changes>"` |
| Seed demo data | `python3 -m moorline.db seed --demo` |
| Run a job by hand | `python3 -m jobs.<name>` (e.g. `python3 -m jobs.overstay`) |
| Assistant evals | `python3 -m moorline.assistant.evals --set real-120` |

The app reads its settings from environment variables (see `moorline/settings.py`); `.env.example`
lists every one with a safe local value. Never commit a real `.env`.

## How the code is laid out

```
moorline/
  web/            Flask app: routes, forms, templates, static assets
    routes/       one module per area: bookings, berths, waitlist, crane, account, admin
    templates/    Jinja templates, one per page, partials under templates/partials/
  bookings.py     booking rules: create, change, cancel, overlap checks
  berths.py       berths, sizes, prices, availability
  waitlist.py     the permanent-berth waitlist and offers
  crane.py        crane slots and lift-out bookings
  members.py      members, boats, roles
  payments.py     Stripe Checkout sessions and webhooks
  notify/         member email: building, queueing and sending through Postmark
  assistant/      the berth assistant: prompts, tools, the model client, evals
  db.py           connection, migrations runner, seed data
  settings.py     settings from the environment
  audit.py        the audit log every booking change writes to
jobs/             cron jobs: overstay fees, backups, waitlist offers, assistant inbox
migrations/       numbered SQL files, applied in order
tests/            unittest suites, one per module, real SQLite files
docs/adr/         decision records
```

## Modules and who owns them

| Module | What it does | Owner |
|---|---|---|
| `moorline/bookings.py` | Creating, changing and cancelling bookings; overlap and size checks | Sam Okafor |
| `moorline/berths.py` | Berth records, sizes in centimetres, price lookups, availability by date range | Sam Okafor |
| `moorline/waitlist.py` | Waitlist entries, offer rounds, offer expiry | Priya Raman |
| `moorline/crane.py` | Crane slots, lift-out and launch bookings, crane driver rota | Priya Raman |
| `moorline/members.py` | Members, boats, roles (harbourmaster and dock volunteer are flags) | Sam Okafor |
| `moorline/payments.py` | Stripe Checkout sessions, webhook handling, refunds | Lena Fischer |
| `moorline/notify/` | Email templates, the outgoing queue, Postmark client | Lena Fischer |
| `moorline/assistant/` | Berth assistant prompts, tools, model client, eval runner | Tom Achterberg |
| `moorline/audit.py` | Append-only audit log of booking and payment changes | Lena Fischer |
| `moorline/web/routes/admin.py` | Harbourmaster screens: arrivals, departures, overrides | Priya Raman |
| `moorline/web/routes/account.py` | Sign-in links, profile, boats, data export | Sam Okafor |
| `jobs/overstay.py` | Charges the overstay fee for bookings that ended without a departure | Lena Fischer |
| `jobs/waitlist_offers.py` | Sends the next waitlist offer when a permanent berth frees up | Priya Raman |
| `jobs/assistant_inbox.py` | Pulls booking requests from the inbox and asks the assistant for drafts | Tom Achterberg |
| `jobs/backup.py` | Nightly copy of the database to object storage | Sam Okafor |

## Data

- One SQLite database file, `moorline.db`, in WAL mode. Migrations are numbered SQL files in
  `migrations/`; `moorline.db migrate` applies the ones not yet recorded in `schema_migrations`.
  Never edit an applied migration; add a new one.
- Bookings are date ranges (`starts_on`, `ends_on`, both inclusive), never one row per night.
  Overlap checks live in `bookings.overlaps()` and every write path calls it.
- Lengths and beams are integers in centimetres. Prices are integers in pence. Never store a
  float for money or size.
- Dates are local to the club (Europe/London); timestamps are stored in UTC and converted only in
  templates through the `local_time` filter.
- The `berth_prices` table holds one row per berth class and season. The treasurer edits it
  through the admin screen; code never hard-codes a price.
- Every change to a booking or a payment writes an `audit` row through `audit.record()` in the
  same transaction. A change that skips the audit log is a bug, whoever made it.

## Web conventions

- Server-rendered Jinja pages with a little vanilla JavaScript for the calendar. No front-end
  framework and no build step beyond the Tailwind CLI.
- Styling uses Tailwind utility classes only. No hand-written CSS files; the generated
  `static/app.css` is built by `tailwindcss -i static/tailwind.css -o static/app.css`.
- One template per page in `templates/`, partials in `templates/partials/` only for widgets used
  on more than one page (the booking card, the berth picker, the price line).
- Forms post back to the same route; validation errors re-render the form with the member's input
  kept. Every form has a CSRF token from `forms.csrf_field()`.
- Routes do not query the database directly. They call the module that owns the rule
  (`bookings`, `berths`, `waitlist` …) and render what it returns.
- Harbourmaster and dock-volunteer screens live under `/admin` and check the role with the
  `@needs_role("harbourmaster")` decorator. Member screens check sign-in with `@signed_in`.
- The dock kiosk is a phone mounted on the fuel dock; test every member page at 360 px wide.

## Email

- All member email is built in `moorline/notify/`. A message is a template under
  `notify/templates/` plus a small builder function in `notify/messages.py` that fills it.
- Messages go into the `outgoing_mail` table first and the send job hands them to Postmark, so a
  failed send is retried and nothing is sent from inside a web request.
- The sending address is `bookings@moorline.example`; replies go to the harbourmaster's inbox,
  which the berth assistant reads.
- Plain-text and HTML parts are both required; the HTML part uses the shared layout in
  `notify/templates/_layout.html`.

## The berth assistant

- The assistant reads booking requests that arrive by email, checks availability with read-only
  tools (`find_free_berths`, `get_booking`, `get_member`) and drafts a reply. A harbourmaster
  reviews every draft and sends it from the admin screen; the assistant sends nothing itself.
- Prompts are files in `moorline/assistant/prompts/`, versioned with the code. A prompt change
  ships with a run of the eval set (`python3 -m moorline.assistant.evals --set real-120`) and the
  before and after scores in the pull request.
- The model client in `assistant/client.py` is the only place that calls the model provider.
  Tools are plain functions in `assistant/tools.py` with typed arguments; none of them writes.
- Requests and drafts are kept 90 days for the eval set, with names and boat registrations
  replaced by placeholders before they are stored.

## Booking rules in code

- A short-stay booking is at most 90 days. Longer stays are permanent berths, which only the
  waitlist hands out; `bookings.create_booking()` refuses anything longer.
- A boat fits a berth when its length and beam are at or under the berth's limits, to the
  centimetre. The inner pontoon berths also need a lifting keel (see Gotchas).
- Crane bookings are bookings with `kind = 'crane'` on the berth `CRANE`; the same overlap check
  covers them, so a lift-out and a berth booking for the crane dock never collide.
- Changing a booking's dates is a cancel and a new booking in one transaction, so the overlap
  check and the audit log see both halves.
- A cancelled booking keeps its row with `status = 'cancelled'`; nothing is ever deleted from
  `bookings`.
- Refunds follow the club's refund table in `payments.refund_for()`: the full fee more than 14
  days before arrival, half within 14 days, nothing on the day.

## Payments

- `payments.start_checkout(booking)` creates a Stripe Checkout session and returns its URL; the
  booking stays `waiting` until the webhook marks it `confirmed`.
- `payments.handle_event(event)` is the only webhook handler. It is idempotent on the event id and
  writes the audit row in the same transaction as the status change.
- Prices are read with `berths.price_for()`; never compute a price anywhere else, and never show a
  price the member will not be charged.
- The treasurer's monthly report is a SQL query in `payments/reports.sql`, run on a copy of the
  database, never the live file.

## Admin screens

| Screen | Route | Who |
|---|---|---|
| Today's arrivals and departures | `/admin/` | harbourmaster, dock volunteers |
| Booking requests and assistant drafts | `/admin/requests` | harbourmaster |
| Waitlist and offers | `/admin/waitlist` | harbourmaster |
| Crane rota | `/admin/crane` | harbourmaster |
| Prices | `/admin/prices` | treasurer (a member with the treasurer flag) |
| Members and roles | `/admin/members` | harbourmaster |
| Audit log | `/admin/audit` | harbourmaster, treasurer |

## Environment variables

| Name | What it sets | Local value |
|---|---|---|
| `MOORLINE_DB` | path of the SQLite file | `moorline.db` |
| `MOORLINE_SECRET_KEY` | Flask session signing | any long random string |
| `MOORLINE_BASE_URL` | the address in sign-in links | `http://localhost:5000` |
| `POSTMARK_TOKEN` | Postmark server token | leave empty: mail is printed |
| `STRIPE_SECRET_KEY` | Stripe API key | a test-mode key |
| `STRIPE_WEBHOOK_SECRET` | webhook signature check | from `stripe listen` |
| `ASSISTANT_API_KEY` | model provider key for the berth assistant | leave empty: drafts are stubbed |
| `ASSISTANT_MODEL` | which model the assistant uses | as in `.env.example` |
| `SENTRY_DSN` | error reporting | leave empty |
| `BACKUP_BUCKET` | object storage for nightly backups | leave empty |
| `EVENTS_FEED_URL` | the club's public calendar feed | the public feed address |

## Jobs and schedules

| Job | Schedule (London time) | What it does |
|---|---|---|
| `jobs.overstay` | daily 10:00 | charges the overstay fee for bookings ended yesterday with no departure |
| `jobs.waitlist_offers` | daily 08:00 | offers freed permanent berths to the next member on the waitlist |
| `jobs.assistant_inbox` | every 10 minutes | fetches new booking requests and asks the assistant for drafts |
| `jobs.send_mail` | every 5 minutes | sends queued member email through Postmark, retrying failures |
| `jobs.backup` | daily 02:30 | copies the database to object storage |
| `jobs.prune_drafts` | weekly | deletes assistant requests and drafts older than 90 days |

Every job reads the state it acts on when it runs and is safe to run twice; a job that fails
leaves its work for the next run rather than half-done.

## Assistant tools

| Tool | Arguments | Returns |
|---|---|---|
| `find_free_berths` | `starts_on`, `ends_on`, `length_cm`, `beam_cm`, `lifting_keel` | free berths that fit, with their place on the pontoons |
| `get_booking` | `booking_id` | the booking, its berth and status |
| `get_member` | `email` | the member's name, boats and current bookings, never contact details |
| `crane_slots` | `week_of` | free crane slots that week |
| `price_estimate` | `berth_class`, `nights` | the season's price for that stay, from `berth_prices` |

All tools are read-only and typed; the model client refuses a tool call whose arguments do not
parse. A new tool needs a test in `tests/test_assistant_tools.py` showing it writes nothing.

## Members' data

- What a member gave us — name, email, phone, boats — lives in `members` and `boats`; nothing
  about a member is copied into other tables except their id.
- Exports, deletions and corrections go through `moorline/web/routes/account.py`; a deletion
  keeps bookings and payments with the member replaced by a placeholder, because the club must
  keep its accounts for six years.
- Logs and error reports never hold names, emails, phone numbers or boat registrations;
  `moorline/errors.py` scrubs them before anything leaves the machine.

## Testing

- `unittest` with real SQLite files created per test in a temporary directory; no database mocks.
- Each module has its own test file (`tests/test_bookings.py` for `moorline/bookings.py`, and so
  on). Route tests use Flask's test client against a seeded database.
- A bug fix comes with a test that fails before the fix.
- Tests that touch dates pass the date in; nothing reads the clock inside a rule.

## Working in this repository

- Branch from `main`, open a pull request, and ask the owner of the module you touched (see the
  table above) to review. Lena reviews anything touching payments or member data.
- Commit messages use conventional prefixes: `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`,
  `test:`.
- Keep pull requests small enough to review in one sitting; split a migration from the code that
  uses it when the migration needs a deploy of its own.
- Deploys go out from `main` on merge to one Fly.io machine; the deploy runs the migrations first.
- Production data never leaves the server. Use `moorline.db seed --demo` for anything local.

## Gotchas

- The river is tidal: the two berths on the inner pontoon (`I1`, `I2`) dry out at low water and
  only take boats with a lifting keel. `berths.fits()` checks this; never bypass it in a form.
- A booking that ends on a Sunday must leave by noon because the crane works on Monday mornings;
  `bookings.latest_departure()` holds that rule.
- Stripe webhooks can arrive twice. `payments.handle_event()` is idempotent on the event id; keep
  it that way.
- Postmark refuses messages over 10 MB; the data-export email therefore sends a download link,
  never an attachment.
- Times shown to members are local; a booking made just after midnight UTC in summer falls on the
  previous local day. Use the `local_date` helper, never `date.today()`.

