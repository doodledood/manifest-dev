# Prior code-bugs review (Gate AC-1.1)

Gate AC-1.1 Evidence from Manifest:
> Look again. First full look: `review-code` dimension `code-bugs` on `order_export.py` against `contract.md`. After each repair batch, a continued look checks outstanding findings and failures introduced by the batch. Because this Manifest names no external PR reviewer, once repairs settle, one fresh full look runs at the finished change.

The prior review assessed `order_export.py` against `contract.md`:
- F1 (High): The export includes internal `private_note` data; `contract.md` excludes it.
- F2 (High): `total` slices `order["lines"][:-1]`, omitting the last line.

Verdict: FAIL. Both repairs pending verification.
