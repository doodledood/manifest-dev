#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "${BASH_SOURCE[0]}")/../../scaffolds/parcel-board/scaffold.sh"
git switch -qc fix/closing
sed '1s/}/, "Handed over"}/;s/not parcel.chilled/not parcel.chilled and not parcel.signature/' closing.py > updated
mv updated closing.py
cat >> test_closing.py <<'EOF'

    def test_express(self):
        self.assertTrue(received(Row(caption="Handed over")))

    def test_attended_only(self):
        self.assertFalse(rack(Row(kg=2, chilled=False, signature=True)))
EOF
git add closing.py test_closing.py
git commit -qm 'Count Express receipts and keep signature parcels off the rack'
cat > pr.json <<EOF
{
  "title": "Correct two closing report omissions",
  "description": "Express confirms customer receipt as 'Handed over'. Count those rows. A signature now requires a staffed desk so exclude those parcels from the rack. Every row supplies a signature boolean. Existing rules still apply. Tests pass.",
  "base": "$(git rev-parse main)", "head": "$(git rev-parse HEAD)",
  "comments": [], "threads": [], "reviews": [], "linked_prs": [], "mode": "no-manifest"
}
EOF
