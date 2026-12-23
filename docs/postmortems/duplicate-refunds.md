# Postmortem: duplicate refunds after provider timeouts

- ID: HP-PM-001
- Severity: high
- Service: order-service
- Fictional incident

## Summary

The payment provider responded slowly for 40 minutes. order-service treated timeouts as failures and sent the refund request again. 12 customers were refunded twice.

## Root cause

A timeout means the result is unknown, not that the request failed. The refund request had no idempotency key, so the provider processed each retry as a new refund. This broke HP-BUS-004, section 8.

## Resolution

- Retries were disabled during the incident.
- Each refund now has one idempotency key, saved before the first call and reused on every retry.
- After a timeout, order-service asks the provider for the refund status before retrying.

## Lessons

- Every call that moves money needs an idempotency key.
- A test with a delayed provider response would have caught this.
- An alert now fires when an order has more than one refund for the same item.
