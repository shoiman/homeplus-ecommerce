# HomePlus: promotion rules

- ID: HP-BUS-002
- Version: 1.1
- Source: `coupons.md`
- Related documents: HP-BUS-001, HP-BUS-003, HP-BUS-005

## 1. Promotion catalog

| ID | Name | Condition | Benefit |
|---|---|---|---|
| P001 | Welcome Discount | First order of a new customer | 10% |
| P002 | Cleaning Week | All cleaning supplies | 20% |
| P003 | Buy 2 Get 1 | Three items of the same category | Third item free |
| P004 | Baby Care | Baby products | 15% |
| P005 | Premium Brands | Products of selected premium brands | 10% |
| P006 | Big Shopping | Order over 500 ILS | 50 ILS |
| P007 | Free Delivery | Order over 250 ILS | Free delivery |

"Over" means strictly greater: an amount of exactly 500 ILS does not meet the P006 condition, and exactly 250 ILS does not meet the P007 condition.

## 2. Promotion conditions

- **P001:** first order of a new customer; requires checking the order history or a new-customer flag.
- **P002:** the product is classified as a cleaning supply.
- **P003:** the purchase has three items of one category; the third is free.
- **P004:** the product is a baby product.
- **P005:** the brand is in the list of selected premium brands. The list itself is not in the source file.
- **P006:** the order amount is strictly over 500 ILS; the discount is 50 ILS. The source file does not say whether the threshold is checked before or after discounts.
- **P007:** the order amount is strictly over 250 ILS; delivery is free.

## 3. Priority

If a product matches several promotions, only the one with the highest priority is applied. In the source example P002 (20%) takes priority over P005 (10%). The full priority matrix for other combinations is not provided and must not be invented.

## 4. Compatibility with coupons

Promotions and coupons can be applied together unless they forbid it. A coupon is not applied to items that take part in P003 Buy 2 Get 1. Coupon minimum amounts are calculated after product promotions and before the coupon itself. Details are in HP-BUS-003.

## 5. Excluded products

These are excluded from promotions:

- products with a special price;
- Gift Cards;
- products in the Clearance category;
- special bundle products.

The source text speaks about exclusion from promotions. It does not say separately whether it also applies to all coupons.

## 6. Maximum discount

The maximum total discount per order is 40% of the product value before discounts. The source document does not specify how the cap is applied technically to fixed discounts, free items and delivery.

## 7. Examples

**P002 + HOME10:** 100 ILS product -> 80 ILS after P002 -> 72 ILS after HOME10. Total discount: 28%.

**P002 versus P005:** if a product matches both promotions, P002 is applied because its priority is higher in the source example.

**P003 + coupon:** the coupon is not applied to the items in the Buy 2 Get 1 set.

## 8. Troubleshooting

- P001: check whether this is the customer's first order.
- P002: check the product category.
- P003: check that there are three items of one category.
- P004: check the baby product category.
- P005: check the premium brand list.
- P006: check the amount and the agreed rule for the threshold.
- P007: check the order amount and the delivery calculation.
