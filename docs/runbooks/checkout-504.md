# Runbook: checkout returns 504

- ID: HP-RUN-001
- Services: checkout-service, payment provider

## Symptom

Customers see 504 Gateway Timeout when paying. The order may stay in `PENDING_PAYMENT`.

## Diagnose

1. Check whether all payments fail or only slow ones.
2. Compare the payment provider response time with the gateway timeout.
3. Check checkout-service logs for timeouts and exhausted connection pools.
4. Check pricing-service response time: checkout calls it before payment.
5. Check for recent deployments of checkout-service or the gateway.

## Restore service

- Provider is slow: show the customer a "payment is being verified" message and stop automatic retries.
- Connection pool is exhausted: restart one checkout-service instance at a time.
- Problem started after a deployment: roll it back.

## Before closing

- Reconcile orders in `PENDING_PAYMENT` with the provider. Never charge again without checking the provider status first.
- Record the cause in the ticket.
