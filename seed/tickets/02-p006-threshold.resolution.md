## Root cause
The threshold was compared with `>=`. Promotions use "over", while coupons use "from", and the code treated them the same way.

## Fix
P006 and P007 now use a strict `>` comparison.

## Verified
Tests at 500.00 and 500.01 ILS for P006, 250.00 and 250.01 ILS for P007.
