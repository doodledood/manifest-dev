"""An order being rung up: its lines, their discounts, and what the customer owes."""

from dataclasses import dataclass, field

from tillroll.catalog import Product
from tillroll.tax import rate_for


@dataclass
class OrderLine:
    sku: str
    name: str
    unit_price: int  # cents
    quantity: int
    category: str
    discount: int = 0  # cents off this line

    @property
    def amount(self) -> int:
        return self.unit_price * self.quantity


@dataclass
class Order:
    lines: dict[str, OrderLine] = field(default_factory=dict)

    def add(self, product: Product, quantity: int = 1) -> OrderLine:
        """Ring up `quantity` of a product."""
        line = OrderLine(product.sku, product.name, product.price, quantity, product.category)
        self.lines[product.sku] = line
        return line

    def subtotal(self) -> int:
        """What the lines cost before discounts and tax."""
        return sum(line.amount for line in self.lines.values())

    def discounts(self) -> int:
        return sum(line.discount for line in self.lines.values())

    def tax(self) -> int:
        """Sales tax on the order, rounded to the cent per line."""
        total = 0
        for line in self.lines.values():
            total += round(line.amount * rate_for(line.category) / 100)
        return total

    def total(self) -> int:
        """What the customer pays."""
        return self.subtotal() - self.discounts() + self.tax()
