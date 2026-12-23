# HomePlus: orders, cancellations and refunds

- ID: HP-BUS-004
- Version: 1.1
- Related documents: HP-BUS-001, HP-BUS-002, HP-BUS-003, HP-BUS-005

## 1. Purpose

Describes the demo life cycle of an order, cancellations and refunds with HomePlus discounts taken into account. Legal deadlines and full return terms are not defined in `coupons.md`.

## 2. Recommended order statuses

`CREATED`, `PENDING_PAYMENT`, `PAID`, `PROCESSING`, `SHIPPED`, `DELIVERED`, `CANCELLED`, `REFUND_PENDING`, `REFUNDED`.

This is a proposed model for the demo project, not statuses from the source coupon file.

## 3. Creating an order

Before creating an order the system must:

1. Get the current cart.
2. Check product prices and stock.
3. Calculate the matching promotions P001-P007.
4. Validate the coupon if one was entered.
5. Make sure no more than one coupon is used.
6. Check the coupon minimum amount after product promotions and before the coupon.
7. Exclude P003 items from the coupon.
8. Check the discount cap of 40% of the product value before discounts.
9. Calculate delivery, taking P007 and FREESHIP into account.
10. Save a snapshot of the order contents and the calculation.

The detailed sequence is in HP-BUS-001, promotion rules are in HP-BUS-002, coupons are in HP-BUS-003.

## 4. Discount data in the order

It is recommended to store promotion IDs, the coupon code, affected products and quantities, original prices, the amount of each discount, the delivery discount and the total. This makes it possible to explain the calculation after the catalog or the rules change.

## 5. Cancellation

Demo process: receive the request, check the order status and whether cancellation is possible, start the cancellation, update the status, start a payment refund if needed and release the reserved stock. The statuses that allow cancellation need a separate definition.

## 6. Refund

Check the order and the returned items, take previously returned quantities into account, calculate the refund from the saved order snapshot, send the refund request and record the result.

## 7. How promotions and coupons affect refunds

- **P001:** it is not defined whether cancelling or returning the first order lets the customer get the Welcome Discount again.
- **P002/P004/P005:** use the discount saved for the item in the order.
- **P003:** rules for a partial return of a Buy 2 Get 1 set are not defined.
- **P006:** rules for recalculating the fixed 50 ILS discount on a partial return are not defined.
- **P007 and FREESHIP:** rules for refunding the delivery cost or restoring free delivery are not defined.
- **Coupons:** rules for restoring a coupon use after a cancellation or refund are not defined.

## 8. Idempotency

Repeated requests must not cause a double cancellation or a double refund. It is recommended to use an idempotency key and check the state of the operation.

## 9. Example

A customer bought a P003 Buy 2 Get 1 set and returns one item. The set contents, the saved discount and the approved partial return rule must be checked. The source file does not define the refund amount for this case.

## 10. Undefined rules

These need a separate decision: return deadlines, statuses that allow cancellation, partial return of P003, delivery refund, restoring the coupon limit, consequences of a return for P001, and recalculation of P006.
