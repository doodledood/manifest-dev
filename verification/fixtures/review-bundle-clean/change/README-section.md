
## Taking items off an order

`Order.remove(sku)` takes a product off the order: its whole line goes, with any discount on it,
and the removed line is returned. Removing a product that is not on the order is a `KeyError` and
leaves the order unchanged.
