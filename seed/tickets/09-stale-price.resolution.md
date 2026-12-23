## Root cause
The product page read the price from the Redis cache with a TTL of one hour. The update did not clear the cached entry.

## Fix
catalog-service deletes the cache entry after the database commit. The TTL was reduced to 5 minutes as a safety net.

## Verified
The new price is visible right after an update.
