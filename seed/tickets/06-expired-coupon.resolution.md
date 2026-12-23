## Root cause
checkout-service reused the validation result saved when the coupon was added.

## Fix
checkout-service now asks pricing-service to validate the coupon again right before creating the order.

## Verified
A coupon that expires between adding and paying is removed with a message.
