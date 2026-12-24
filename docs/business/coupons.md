# HomePlus: discount and coupon rules

## 1. Promotion types

| ID | Promotion | Condition | Discount |
|---|---|---|---|
| P001 | Welcome Discount | First order of a new customer | 10% |
| P002 | Cleaning Week | All cleaning supplies | 20% |
| P003 | Buy 2 Get 1 | Three items of the same category | Third item free |
| P004 | Baby Care | Baby products | 15% |
| P005 | Premium Brands | Products of selected premium brands | 10% |
| P006 | Big Shopping | Order over 500 ILS | 50 ILS |
| P007 | Free Delivery | Order over 250 ILS | Free delivery |

## 2. Coupon types

| Coupon | Condition | Benefit |
|---|---|---|
| HOME10 | Any order from 100 ILS | 10% |
| EXTRA15 | Order from 200 ILS | 15% |
| NEWUSER | First purchase only | 50 ILS |
| CLEAN20 | Cleaning supplies from 150 ILS | 20% |
| BABY10 | Baby products | 10% |
| VIP25 | VIP customers only | 25% |
| FREESHIP | Any order from 150 ILS | Free delivery |

## 3. Combination rules

These business rules define how coupons interact with promotions.

### Rule 1. Promotion + Coupon

Promotions and coupons can be applied together unless they forbid it.

Example: Ariel laundry powder costs 100 ILS. P002 gives 20% off, and the customer enters HOME10 for another 10%.

- 100 ILS -> 80 ILS after the promotion.
- 80 ILS -> 72 ILS after the coupon.
- Total discount: 28%.

### Rule 2. Coupon Exclusion

Some promotions forbid additional coupons.

Example: a product is in P003 Buy 2 Get 1 and the customer enters HOME10. The system does not apply HOME10 to the items that take part in Buy 2 Get 1.

### Rule 3. Only One Coupon

Only one coupon is allowed per order. If the customer enters a second coupon, the system must replace the previous one after the new coupon has been validated successfully. FREESHIP is a coupon and counts as this one coupon (ticket #15).

### Rule 4. Promotion Priority

If several promotions match the same product, only the one with the highest priority is applied.

Example: a product costs 100 ILS and matches P002 Cleaning Week (20%) and P005 Premium Brands (10%). P002 is applied because its priority is higher.

### Rule 5. Coupon Minimum Amount

The minimum order amount for a coupon is calculated after product promotions but before the coupon itself.

Example: the cart is 250 ILS, the promotion gives 20% off, so the amount after the promotion is 200 ILS. EXTRA15 requires 200 ILS, so the coupon is applied.

### Rule 6. Coupon Usage Limit

- Single-use coupons: once per customer.
- General coupons: 1,000 uses at most.
- VIP25: 3 uses per customer at most.

### Rule 7. Free Shipping Combination

FREESHIP counts as the one coupon of the order. It can be combined with product promotions unless the terms of a specific promotion exclude delivery, but not with a second coupon (decision in ticket #15).

### Rule 8. Discount Cap

The total discount on one order cannot exceed 40% of the product value before discounts.

### Rule 9. Excluded Products

These products are excluded from promotions:

- products with a special price;
- Gift Cards;
- products in the Clearance category;
- products in special bundle offers.

### Rule 10. Coupon Validation

A coupon is validated when it is added to the cart and again before the order is placed. If it has expired or its conditions are no longer met, it is removed from the order and the customer is notified.
