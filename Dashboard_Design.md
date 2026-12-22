# Dashboard Design Specification

## Global filters
Add slicers for:
- Order Date (Between)
- Region
- Category
- Sales Channel
- Customer Segment

Keep slicers synced across all three pages where appropriate. Add a **Reset filters** bookmark/button if desired.

## Page 1 — Executive Overview
**Purpose:** Give leadership a quick view of business health.

Top row KPI cards:
- Total Sales (currency: INR, display units: Lakhs or Millions)
- Total Profit
- Total Orders
- Profit Margin %

Visuals:
1. Line chart: `Date[Year-Month]` vs `[Total Sales]` (sort ascending by Year-Month).
2. Clustered bar chart: `Sales[Region]` vs `[Total Sales]`.
3. Donut chart: `Sales[Category]` with `[Total Sales]`.
4. Column chart: `Date[Year]` vs `[Total Profit]`.

## Page 2 — Product & Category
**Purpose:** Identify best-performing and low-performing products.

Visuals:
1. Horizontal bar: Product vs Total Sales; sort descending; apply Top N = 10.
2. Matrix: Category and Product rows; Total Sales, Total Profit, Profit Margin %, Units Sold values.
3. Scatter chart: Average Discount % vs Profit Margin %; product as details (optional).
4. Bar chart: Category vs Total Profit.

## Page 3 — Regional & Channel
**Purpose:** Compare geography and route to market.

Visuals:
1. Filled map or Azure Maps: City with Total Sales (only if map visuals are enabled).
2. Bar chart: Region vs Total Sales and Total Profit.
3. Stacked column: Sales Channel vs Total Sales split by Customer Segment.
4. Matrix: Region, City, Total Orders, Total Sales, Total Profit, Profit Margin %.

## Formatting guidance
- Use a clean light background and consistent 2–3 color palette.
- Use INR currency formatting for sales, cost, and profit.
- Format percentage measures as Percentage with 1 decimal place.
- Use clear titles and meaningful tooltips.
- Add page navigation buttons and drill-through from Region to City if comfortable.
- Add a report title and a small note: “Sample synthetic data for portfolio demonstration.”
