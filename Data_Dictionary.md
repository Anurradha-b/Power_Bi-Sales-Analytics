# Data Dictionary

Dataset: `sales_data.csv` — 1,200 fictional order-line records dated 2024-01-01 to 2025-12-31.

| Column | Type | Meaning |
|---|---|---|
| OrderID | Text | Unique order identifier; one row per order line in this sample |
| OrderDate | Date | Date the order was placed |
| Region | Text | Sales region |
| City | Text | City associated with the sale |
| Category | Text | Product category |
| Product | Text | Product name |
| SalesChannel | Text | Online, Retail Store, or Distributor |
| CustomerSegment | Text | Consumer, Corporate, or Small Business |
| Quantity | Whole number | Units sold |
| UnitPrice | Decimal | Unit selling price before discount, in INR |
| DiscountPct | Decimal | Discount fraction (e.g. 0.10 = 10%) |
| SalesAmount | Decimal | Quantity × UnitPrice × (1 − DiscountPct), in INR |
| CostAmount | Decimal | Estimated cost amount, in INR |
| ProfitAmount | Decimal | SalesAmount − CostAmount, in INR |

## Assumptions
- Data is synthetic and randomly generated for learning purposes.
- Cost is simulated using a product/order-level cost ratio; it is not actual company cost.
- `OrderID` is unique in this generated sample. If adapting to a real line-item dataset with multiple lines per order, retain DISTINCTCOUNT for order count.
- No personal information is included.
