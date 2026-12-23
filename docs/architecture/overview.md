# HomePlus: system overview

- ID: HP-ARC-001
- Fictional system for a demo knowledge base

## Services

| Service | Responsibility | Depends on |
|---|---|---|
| catalog-service | Products, categories, brands, base prices, stock | PostgreSQL, Redis cache |
| pricing-service | Promotions P001-P007, coupons, the 40% cap | catalog-service, PostgreSQL |
| checkout-service | Cart, coupon revalidation, order creation | pricing-service, payment provider |
| order-service | Order statuses, cancellations, refunds, order snapshot | PostgreSQL, payment provider |

## Placing an order

1. checkout-service asks pricing-service to recalculate the cart.
2. pricing-service reads products from catalog-service and returns the total with a breakdown.
3. checkout-service revalidates the coupon and calls the payment provider.
4. order-service saves the order with a snapshot of the calculation (see HP-ADR-001).

Business rules are in `docs/business`. Start with HP-BUS-001 for the calculation order.
