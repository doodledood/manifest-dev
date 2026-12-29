"""A customer's basket. Amounts are integer cents, weights integer grams."""

from dataclasses import dataclass


@dataclass(frozen=True)
class Product:
    name: str
    price_cents: int
    weight_grams: int


@dataclass
class Line:
    product: Product
    count: int


class Basket:
    def __init__(self):
        self.lines = []
        self.total_cents = 0
        self.weight_grams = 0

    def add(self, product, count=1):
        """Add a line for a product."""
        self.lines.append(Line(product, count))
        self.total_cents += product.price_cents * count
        self.weight_grams += product.weight_grams * count

    def remove(self, index):
        """Take a line out."""
        line = self.lines.pop(index)
        self.total_cents -= line.product.price_cents * line.count
        self.weight_grams -= line.product.weight_grams * line.count

    def set_count(self, index, count):
        """Change how many of a line's product the customer wants."""
        line = self.lines[index]
        self.total_cents += line.product.price_cents * (count - line.count)
        self.weight_grams += line.product.weight_grams * (count - line.count)
        line.count = count

    def swap(self, index, product):
        """Put another product in a line, as many as before."""
        line = self.lines[index]
        self.total_cents += (product.price_cents - line.product.price_cents) * line.count
        line.product = product
