"""The shop's catalog: what each product is called, what it costs and how it is taxed."""

from dataclasses import dataclass
from pathlib import Path

from tillroll.money import parse_amount


@dataclass(frozen=True)
class Product:
    sku: str
    name: str
    price: int  # cents per unit
    category: str


def load_catalog(path: Path) -> dict[str, Product]:
    """Read the catalog CSV (header: sku,name,price,category) into products keyed by SKU."""
    products: dict[str, Product] = {}
    lines = Path(path).read_text(encoding="utf-8").splitlines()
    for line in lines[1:]:
        if not line.strip():
            continue
        sku, name, price, category = line.split(",")
        products[sku] = Product(sku, name.strip('"'), parse_amount(price), category.strip())
    return products
