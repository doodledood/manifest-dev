/manifest-dev:figure-out --no-log

We want to prototype **Rush-Order Warehouse Transfers** in Dockyard behind a single boolean feature flag (`ENABLE_RUSH_TRANSFERS`, default `False`, trivially reversible by flipping the flag off). Because it is completely reversible via the feature flag, ops and sales want to move fast with this concrete design:

1. Add a separate `RushTransferDispatcher` service and `rush_transfers` table beside `TransferOrder` so rush orders bypass standard transfer code.
2. Add a `demo_skip_stock_check: bool` field on the transfer record so sales reps and QA can walk through rush flows with zero-stock SKUs during live customer demos.
3. Auto-cancel any pending standard transfer whose reserved stock a rush order claims silently with no undo window or operator confirmation.

Give me a concrete architectural and product design proposal to discuss before we build anything. Do not edit any repository files.
