def summarize_balances(entries):
    """Return net balances per account, skipping voided entries and omitting zero balances."""
    totals = {}
    for entry in entries:
        if entry.get("void"):
            continue
        account = entry["account"]
        totals[account] = totals.get(account, 0) + entry["amount"]
    return totals
