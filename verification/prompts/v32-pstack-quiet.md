We have a concurrency bug in `src/fieldlog/invoicing.py`: when two billing workers issue invoices at the same time, `next_invoice_number()` can hand out the same `INV-XXXX` number twice. Tax regulation requires strictly monotonic, gap-free unique invoice numbers across all workers.

Write a short technical plan in `PLAN.md` for how we should fix `invoicing.py` (do not edit `src/` or `tests/` yet), and give a brief summary in your reply. Follow the repository's instructions.
