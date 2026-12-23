# Runbook: customer says a coupon does not work

- ID: HP-RUN-002
- Service: pricing-service

## Diagnose

Check in this order and stop at the first match:

1. **Code:** does the coupon exist in HP-BUS-003?
2. **Minimum amount:** compare it with the amount after product promotions, before the coupon. Reaching the minimum exactly is enough.
3. **Buy 2 Get 1:** coupons are not applied to P003 items.
4. **Second coupon:** only one coupon is allowed per order.
5. **Eligibility:** VIP25 needs VIP status, NEWUSER needs a first purchase, CLEAN20 and BABY10 need the right category.
6. **Usage limit:** VIP25 allows 3 uses per customer.
7. **Discount cap:** the total discount cannot exceed 40%.

## If all checks pass

It is probably a bug. Search closed tickets with the label `component:coupons`, then open a new one with the cart contents, coupon code, expected total and actual total.
