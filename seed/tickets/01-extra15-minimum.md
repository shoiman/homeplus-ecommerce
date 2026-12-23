## Symptom
A 250 ILS cart with a 20% product promotion comes to 200 ILS. EXTRA15 is rejected with MIN_ORDER_NOT_REACHED.

## Expected
The coupon is applied: its condition is an order from 200 ILS, and the minimum is checked after product promotions.

## Actual
The coupon is rejected at exactly 200 ILS and works at 201 ILS.

## Related documents
coupons.md Rule 5, HP-BUS-003
