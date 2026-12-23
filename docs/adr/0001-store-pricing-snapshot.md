# ADR 0001: store a pricing snapshot in every order

- ID: HP-ADR-001
- Status: accepted

## Context

Prices, promotions and coupons change after an order is placed. Refunds and support questions need the numbers the customer actually saw. Recalculating with current rules gives a different result.

## Decision

order-service saves a snapshot when the order is created: original prices, promotion IDs, coupon code, amount of each discount, delivery discount and total. Refunds are calculated only from the snapshot.

## Alternatives

- **Recalculate on demand.** Less data, but wrong after any price or rule change.
- **Version all rules and prices.** Precise, but much more complex for the same result.

## Consequences

- Refunds are stable and can be explained.
- Orders take more storage, and duplicated data is accepted.
- A calculation mistake stays in the snapshot and must be corrected explicitly.
