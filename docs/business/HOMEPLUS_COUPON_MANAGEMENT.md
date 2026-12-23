# HomePlus: coupon management

- ID: HP-BUS-003
- Version: 1.1
- Source of business rules: `coupons.md`
- Related documents: HP-BUS-001, HP-BUS-002, HP-BUS-004

## 1. Purpose

Describes the existing HomePlus coupons, their conditions, limits and interaction with promotions. This is the coupon catalog from the source `coupons.md`, not new offers.

## 2. Coupon catalog

| Coupon | Condition | Benefit |
|---|---|---|
| HOME10 | Any order from 100 ILS | 10% |
| EXTRA15 | Order from 200 ILS | 15% |
| NEWUSER | First purchase only | 50 ILS |
| CLEAN20 | Cleaning supplies from 150 ILS | 20% |
| BABY10 | Baby products | 10% |
| VIP25 | VIP customers only | 25% |
| FREESHIP | Any order from 150 ILS | Free delivery |

The source file does not give start and end dates for coupons.

## 3. Combination rules

### Rule 1: Promotion + Coupon

Promotions and coupons can be applied together unless they forbid it. Example: 100 ILS product -> P002 lowers the price to 80 ILS -> HOME10 lowers it to 72 ILS. Total discount: 28%.

### Rule 2: Coupon Exclusion

A coupon is not applied to items that take part in P003 Buy 2 Get 1.

### Rule 3: Only One Coupon

Only one coupon is allowed per order. A new coupon replaces the previous one after successful validation. A failed validation of the new coupon must not by itself remove the coupon that was applied before.

### Rule 4: Promotion Priority

If several promotions match a product, the one with the highest priority is applied. In the source example P002 (20%) takes priority over P005 (10%). The full priority matrix is not provided.

### Rule 5: Coupon Minimum Amount

The coupon minimum amount is calculated after product promotions but before the coupon. Example: cart 250 ILS, product discount 20%, amount after the promotion 200 ILS. EXTRA15 with a 200 ILS minimum is applied.

### Rule 6: Coupon Usage Limit

- Single-use coupons: once per customer.
- General coupons: 1,000 uses at most.
- VIP25: 3 uses per customer at most.

The source file does not say which of the other coupons are single-use and which are general. This must not be assumed.

### Rule 7: Free Shipping Combination

FREESHIP can be combined with any product promotions and coupons unless the terms of a specific promotion exclude delivery. At the same time, Rule 3 limits an order to one coupon. The source file gives no explicit exception from the one-coupon rule for FREESHIP.

### Rule 8: Discount Cap

The maximum total discount per order is 40% of the product value before discounts. The source file does not specify how fixed discounts, free items and delivery are treated within this cap.

### Rule 9: Excluded Products

Products with a special price, Gift Cards, Clearance and special bundle products are excluded from promotions. The source document does not specify whether this exclusion also applies to coupons.

### Rule 10: Coupon Validation

A coupon is validated when added to the cart and again before the order is placed. If it has expired or its conditions are no longer met, it is removed from the order and the customer is notified. The source file contains no specific coupon dates.

## 4. Validation process

1. Get the coupon code and the cart.
2. Find the coupon in the catalog.
3. Check the coupon conditions: minimum amount, product category or customer status.
4. For the minimum amount, use the amount after product promotions but before the coupon.
5. Check the usage limit.
6. Check the P003 exclusion and other compatibility restrictions.
7. Check the 40% discount cap.
8. Apply the coupon.
9. Validate again before the order is placed.

## 5. Recommended technical results

`VALID`, `NOT_FOUND`, `INACTIVE`, `EXPIRED`, `MIN_ORDER_NOT_REACHED`, `USAGE_LIMIT_REACHED`, `NOT_ELIGIBLE`, `INCOMPATIBLE_PROMOTION`, `DISCOUNT_CAP_EXCEEDED`.

These are proposed API statuses, not error codes listed in the source business file.

## 6. Not defined by the source file

- Validity dates of each coupon.
- Which coupons are single-use and which are general.
- How VIP status is determined.
- How the 1,000-use limit is distributed.
- Whether excluded products are also excluded from coupons.
- How the 40% cap applies to fixed discounts and free items.
- Whether FREESHIP is an exception to the one-coupon-per-order rule.

These parameters require a separate business decision.
