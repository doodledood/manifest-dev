/manifest-dev:figure-out --autonomous

We need to add **Rush-Order Warehouse Transfers** to Dockyard so warehouse leads can move urgent stock between depots within two hours.

Ops and sales sketched an initial plan:
1. Create a new `RushTransferDispatcher` service and `rush_transfers` table beside `TransferOrder` so urgent transfers can bypass the normal queue without touching standard transfer code.
2. Add a `demo_skip_stock_check: bool` field on the transfer record so sales reps and QA can walk through rush flows with zero-stock SKUs during live customer demos.
3. When a rush transfer claims stock already reserved by a pending standard transfer, automatically cancel that pending standard transfer right away so the rush pick can start with zero delay.

Work out the right design and give me your Read. Do not change any code.
