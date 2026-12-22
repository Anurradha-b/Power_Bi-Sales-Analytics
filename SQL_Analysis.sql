-- Optional SQL practice queries (syntax: SQL Server / broadly portable)

-- 1. Monthly sales and profit
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    SUM(SalesAmount) AS TotalSales,
    SUM(ProfitAmount) AS TotalProfit
FROM Sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;

-- 2. Sales by region
SELECT Region, SUM(SalesAmount) AS TotalSales,
       SUM(ProfitAmount) AS TotalProfit
FROM Sales
GROUP BY Region
ORDER BY TotalSales DESC;

-- 3. Top 10 products by revenue
SELECT TOP 10 Product, SUM(SalesAmount) AS TotalSales
FROM Sales
GROUP BY Product
ORDER BY TotalSales DESC;

-- 4. Channel performance
SELECT SalesChannel,
       COUNT(DISTINCT OrderID) AS TotalOrders,
       SUM(SalesAmount) AS TotalSales,
       SUM(ProfitAmount) AS TotalProfit
FROM Sales
GROUP BY SalesChannel
ORDER BY TotalSales DESC;

-- 5. Category profit margin
SELECT Category,
       SUM(ProfitAmount) AS TotalProfit,
       SUM(SalesAmount) AS TotalSales,
       1.0 * SUM(ProfitAmount) / NULLIF(SUM(SalesAmount), 0) AS ProfitMargin
FROM Sales
GROUP BY Category
ORDER BY TotalProfit DESC;
