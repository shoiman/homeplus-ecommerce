## Root cause
The exclusion check looked at `specialPrice` and `isGiftCard` only.

## Fix
The check now covers all four flags: `specialPrice`, `isGiftCard`, `isClearance`, `isSpecialBundle`.

## Verified
One test per flag for each product promotion.
