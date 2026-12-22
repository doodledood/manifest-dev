/manifest-dev-tools:write-goal Update our goal for me, please. The one below is what the agent is working from now.

I tried yesterday's build. Swiss invoices show 7.7% VAT, and it has been 8.1% since January 2024. The rate has to follow the date of the invoice, so older ones keep 7.7%.

Current goal:
```text
Our bookkeepers download any invoice as a PDF from the invoice page, instead of copying it into a document by hand. The PDF shows the seller, the customer, the invoice number and date, every line with its amount, the VAT rate and amount for the customer's country, and the total, with the same figures as the invoice page to the cent. It opens in any PDF reader and prints on A4. A bookkeeper who may not see an invoice cannot download it. Leave the payments/ folder and the stored invoices alone. How the PDF is made is yours to choose. Done when tests/test_invoice_pdf.py covers a German, a Swiss and a French customer and an invoice of three pages, and make test passes. Stop at a ready pull request; do not merge it.
```
