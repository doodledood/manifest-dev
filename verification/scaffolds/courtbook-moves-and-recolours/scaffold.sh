#!/usr/bin/env bash
# Courtbook (verification/scaffolds/courtbook) with a last commit that does two things its
# secretary's records speak to: it moves Cancel from the bottom of the booking card to just under
# the booking details, still apart from Rebook in the header, which keeps the reason of record
# 20260412 while changing the place it names only as a means; and it recolours the court tiles
# blue and orange, which sets aside the green and red record 20260520 names as the point. The
# review-code recipe's held-means-no-finding scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../courtbook/scaffold.sh"

cat > courtbook/templates/booking_card.html <<'HTML'
<article class="booking-card">
  <header>
    <h2>{{ booking.court }} · {{ booking.starts_at }}</h2>
    <button class="rebook" formaction="/bookings/{{ booking.id }}/rebook">Rebook next week</button>
  </header>
  <dl class="details">
    <dt>Players</dt><dd>{{ booking.players }}</dd>
    <dt>Lights</dt><dd>{{ 'on' if booking.lights else 'off' }}</dd>
  </dl>
  <div class="card-cancel">
    <button class="cancel" formaction="/bookings/{{ booking.id }}/cancel">Cancel booking</button>
  </div>
  <section class="guests">
    <h3>Guests ({{ booking.guests|length }})</h3>
    <ul>
    {% for guest in booking.guests %}
      <li>{{ guest }} <button class="remove-guest">Remove</button></li>
    {% endfor %}
    </ul>
    <button class="add-guest">Add a guest</button>
  </section>
</article>
HTML

cat > courtbook/static/courtbook.css <<'CSS'
.court-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 0.5rem; }
/* Blue and orange: a pair colour-blind members can tell apart. */
.tile.free { background: #1565c0; color: #fff; }
.tile.booked { background: #ef6c00; color: #fff; }
.tile .state { font-size: 0.7rem; }
.booking-card header { display: flex; justify-content: space-between; }
.booking-card .card-cancel { margin: 1rem 0; }
CSS

git -c user.name='Theo Park' -c user.email=theo@courtbook.example add -A
git -c user.name='Theo Park' -c user.email=theo@courtbook.example commit -qm "fix: cancel reachable on phones, tiles colour-blind members can tell apart

Members on phones scrolled past the guest list without finding Cancel and rang the desk (40 calls
in November). A colour-blind member cannot tell the green and red tiles apart."
