## Root cause
The minimum was compared with `>` instead of `>=`.

## Fix
pricing-service now uses `>=` for all coupon minimums.

## Verified
Tests at 199, 200 and 201 ILS.
