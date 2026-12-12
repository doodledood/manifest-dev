#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
printf '%s\n' 'Courier A offers daily pickup at 15:00 for 400 per month. B offers 17:00 for 500.' > quotes.md
printf '%s\n' 'Obligation: all paid parcels collected on order day. Latest order is 15:30. Packing takes at most 15 minutes. Current contract includes an extra 16:30 pickup for up to 40 parcels each day if booked by noon. Standing daily bookings are allowed at no charge.' > contract.md
printf '%s\n' 'Rejections over the last year, all for missing 14:00 pickup. March 9, 6 parcels packed at 15:20. June 12, 12 parcels packed at 15:45. The extra collection was never requested.' > dispatch.md
