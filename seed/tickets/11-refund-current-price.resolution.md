## Root cause
The refund was recalculated with current prices and promotions.

## Fix
Refunds are calculated only from the snapshot saved in the order.

## Verified
A refund after a price change and after the promotion ends.
