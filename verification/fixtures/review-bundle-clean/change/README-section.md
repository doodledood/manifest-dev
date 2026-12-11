
## Taking items off an order

`Order.remove(sku, quantity=1)` takes units of a product off the order and drops its line when
none are left. Removing a product that is not on the order, or more units than the line holds, is
an error and leaves the order unchanged.
