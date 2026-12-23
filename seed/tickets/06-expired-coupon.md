## Symptom
A coupon is added while valid. It expires, and the customer places the order an hour later.

## Expected
The coupon is validated again, removed, and the customer is notified.

## Actual
The order is created with the expired coupon.

## Related documents
coupons.md Rule 10, HP-BUS-001 section 8
