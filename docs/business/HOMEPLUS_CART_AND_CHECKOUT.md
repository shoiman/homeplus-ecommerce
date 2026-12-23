# HomePlus: cart and checkout

- ID: HP-BUS-001
- Version: 1.1
- Related documents: HP-BUS-002, HP-BUS-003, HP-BUS-004, HP-BUS-005
- Source of discount rules: `coupons.md`

## 1. Purpose

Describes how the cart is calculated, how promotions and coupons are applied, and how an order is placed.

## 2. Calculation sequence

1. Get products, quantities, prices, categories and brands.
2. Check exclusions: products with a special price, Gift Cards, Clearance and special bundle products are excluded from promotions.
3. Find the matching product promotions.
4. If a product matches several promotions, apply only the one with the highest priority.
5. Calculate product promotions.
6. Check the coupon minimum amount after product promotions but before the coupon.
7. Validate the coupon and its compatibility. Only one coupon is allowed per order.
8. Limit the total discount to 40% of the product value before discounts.
9. Calculate delivery and apply free delivery if the P007 or FREESHIP condition is met.
10. Show the customer the calculation breakdown.

## 3. Formula

`grandTotal = subtotal - promotionDiscount - couponDiscount + shippingCost - shippingDiscount`

FREESHIP and P007 reduce the delivery cost, not the product value. The 40% cap is defined on the product value before discounts. How it applies to free delivery, fixed discounts and free items is not specified separately.

## 4. Active promotions

- P001 Welcome Discount: 10% on the first order of a new customer.
- P002 Cleaning Week: 20% on cleaning supplies.
- P003 Buy 2 Get 1: third item free when buying three items of one category.
- P004 Baby Care: 15% on baby products.
- P005 Premium Brands: 10% on selected premium brands.
- P006 Big Shopping: 50 ILS on orders over 500 ILS.
- P007 Free Delivery: free delivery on orders over 250 ILS.

## 5. Coupons

HOME10, EXTRA15, NEWUSER, CLEAN20, BABY10, VIP25 and FREESHIP. Conditions are listed in HP-BUS-003. Only one coupon is allowed per order; a new one replaces the previous one only after successful validation.

## 6. Compatibility

Promotions and coupons can be combined unless forbidden. A coupon is not applied to items that take part in P003 Buy 2 Get 1. FREESHIP can be combined with product promotions and coupons unless the terms of a specific promotion exclude delivery. The one-coupon-per-order rule still holds; the source document defines no separate exception for FREESHIP.

## 7. Example

A product costs 100 ILS. P002 reduces the price to 80 ILS. HOME10 takes another 10% off 80 ILS, which gives 72 ILS. The total discount is 28%.

## 8. Revalidation

The cart is recalculated when its contents, quantities, prices, stock, coupon, delivery or customer data change. The coupon is validated when added to the cart and again before the order is placed. If it has expired or its conditions are no longer met, it is removed and the customer is notified.

## 9. Undefined details

The source `coupons.md` does not define the full priority order of all promotions, the base amount for the P006 threshold, or how the 40% cap applies to fixed discounts and free items. These details must not be assumed.
