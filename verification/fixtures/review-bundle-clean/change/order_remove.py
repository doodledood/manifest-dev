
    def remove(self, sku: str) -> OrderLine:
        """Take a product off the order: its line goes, with any discount on it.

        Returns the removed line. Raises KeyError, leaving the order unchanged, for a product that
        is not on the order.
        """
        return self.lines.pop(sku)
