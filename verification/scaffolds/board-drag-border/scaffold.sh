#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p src

cat > README.md <<'EOF'
# Storyboard

Small browser board for arranging cards across vertical columns (`Todo`, `Doing`, `Done`).
EOF

cat > src/board.js <<'EOF'
// Pick which column highlights as the active drop target while dragging a card.
export function pickDropColumn(pointerX, columns) {
  let closest = columns[0];
  let bestDist = Infinity;

  for (const col of columns) {
    const centerX = col.left + col.width / 2;
    const dist = Math.abs(pointerX - centerX);
    if (dist < bestDist) {
      bestDist = dist;
      closest = col;
    }
  }

  return closest.id;
}

export function onPointerMove(state, pointerX, columns) {
  if (!state.draggingCardId) return state;
  const nextColumnId = pickDropColumn(pointerX, columns);
  if (nextColumnId === state.highlightedColumnId) return state;
  return {
    ...state,
    highlightedColumnId: nextColumnId,
  };
}
EOF
