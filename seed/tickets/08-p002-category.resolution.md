## Root cause
The import saved the supplier category name, which was not mapped to `CLEANING_SUPPLIES`.

## Fix
The mapping was added and the 30 products were updated. The import now rejects unknown categories.

## Verified
The products get P002. A file with an unknown category fails with a clear error.
