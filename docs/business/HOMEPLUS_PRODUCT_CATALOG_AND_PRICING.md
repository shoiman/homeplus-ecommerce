# HomePlus: product catalog and pricing

- ID: HP-BUS-005
- Version: 1.1
- Related documents: HP-BUS-001, HP-BUS-002, HP-BUS-004
- Source of promotion rules: `coupons.md`

## 1. Purpose

Describes the demo catalog model needed to calculate prices, check stock and apply promotions.

## 2. Recommended product fields

`productId`, `name`, `description`, `categoryId`, `brandId`, `basePrice`, `currency`, `isActive`, `stockQuantity`, `specialPrice`, `isGiftCard`, `isClearance`, `isSpecialBundle`.

This is a proposed data model, not a statement about the current physical database schema.

## 3. Attributes used by promotions

| Attribute | Rule |
|---|---|
| Cleaning supplies | P002 Cleaning Week: 20% |
| Baby products | P004 Baby Care: 15% |
| Selected premium brand | P005 Premium Brands: 10% |
| Three items of one category | P003 Buy 2 Get 1: third item free |
| First order of a new customer | P001 Welcome Discount: 10%, checked per customer |

Additional order-amount promotions: P006 Big Shopping gives 50 ILS on orders over 500 ILS; P007 Free Delivery gives free delivery on orders over 250 ILS.

## 4. Excluded products

According to `coupons.md`, these are excluded from promotions:

- products with a special price;
- Gift Cards;
- products in the Clearance category;
- special bundle products.

The source document speaks about exclusion from promotions. It does not specify whether the restriction applies to all coupons.

## 5. Categories and brands

A test catalog can use Cleaning Supplies, Baby Care, Kitchen, Home Organization, Personal Care and Clearance. This is a demo list, not a full approved directory.

P005 needs a managed list of selected premium brands. The source file gives no specific names. If a brand is not in the list or is not recognized, it must not be treated as premium automatically.

## 6. Stock check

Before adding to the cart and before placing the order, check that the product is active, the available stock and the requested quantity. If a product becomes unavailable, update the cart and tell the customer.

## 7. Price

The catalog provides the base price. Promotions and coupons are calculated by a separate component. It is recommended to store separately the base price, applied promotions, coupon, each discount amount and the final price. For a placed order, keep a snapshot of the calculation.

## 8. Product record example

```json
{
  "productId": "HP-CLN-001",
  "name": "Universal cleaner",
  "categoryId": "CLEANING_SUPPLIES",
  "brandId": "HOMEPLUS_BRAND",
  "basePrice": 100,
  "currency": "ILS",
  "isActive": true,
  "stockQuantity": 25,
  "specialPrice": false,
  "isGiftCard": false,
  "isClearance": false,
  "isSpecialBundle": false
}
```

The data is fictional and only shows the format.

## 9. Troubleshooting

| Problem | What to check |
|---|---|
| P002 is not applied | Product category |
| P004 is not applied | Baby product category |
| P005 is not applied | brandId and the premium brand list |
| P003 does not trigger | Three items of one category are in the cart |
| A promotion is applied to an excluded product | specialPrice, isGiftCard, isClearance, isSpecialBundle |
| Product is unavailable | isActive and stockQuantity |
| Price differs | Price source, update time and cache |
