# Order export contract

`export_order(order)` returns the order identifier unchanged (string), the total price of all lines
(`sum(line["quantity"] * line["unit_price"])`), and the line SKUs in input order. An empty order has
a total of zero. Internal `private_note` values must never enter the export.
