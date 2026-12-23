## Root cause
Timeouts were treated as failures, and refund requests had no idempotency key.

## Fix
One idempotency key per refund, saved before the first call. After a timeout the refund status is checked before retrying.

## Verified
A test with a delayed provider response creates one refund.
