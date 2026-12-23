## Root cause
The old coupon was removed before the new one was validated.

## Fix
The new coupon is validated first. The replacement happens only after a VALID result.

## Verified
Replacement with a valid, an expired and a not eligible coupon.
