
    def remove(self, sku: str, quantity: int = 1) -> None:
        """Take `quantity` units of a product off the order, dropping its line at zero.

        Raises KeyError for a product not on the order, and ValueError for a quantity that is not
        positive or exceeds what is on the line.
        """
        line = self.lines[sku]
        if not 0 < quantity <= line.quantity:
            raise ValueError(f"cannot remove {quantity} of {line.quantity} {sku}")
        line.quantity -= quantity
        if line.quantity == 0:
            del self.lines[sku]
