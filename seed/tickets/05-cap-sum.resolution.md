## Root cause
The cap check added the percentages (20% + 25% = 45%). Discounts are applied one after another, so the real total is 40%.

## Fix
The cap is checked on amounts in ILS, not on the sum of percentages.

## Verified
P002 + VIP25 gives 60 ILS, P002 + HOME10 gives 72 ILS.
