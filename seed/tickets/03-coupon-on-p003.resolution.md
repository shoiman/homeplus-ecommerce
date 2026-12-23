## Root cause
The coupon was calculated on the cart total, not on the items it is allowed for.

## Fix
The coupon base now excludes every item that takes part in P003.

## Verified
Carts with only a P003 set, only other products, and both.
