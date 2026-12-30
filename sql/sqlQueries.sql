SELECT ROUND(SUM(Revenue), 2) AS TotalRevenue,
       ROUND(SUM(TotalCost), 2) AS TotalCost,
       ROUND(SUM(Profit), 2) AS TotalProfit
FROM SportsSales;

SELECT ProductCategory, ROUND(SUM(Revenue), 2) AS Revenue,
       ROUND(SUM(Profit), 2) AS Profit, SUM(Quantity) AS UnitsSold
FROM SportsSales
GROUP BY ProductCategory
ORDER BY Revenue DESC;

SELECT ProductName, ROUND(SUM(Revenue), 2) AS Revenue,
       SUM(Quantity) AS UnitsSold
FROM SportsSales
GROUP BY ProductID, ProductName
ORDER BY Revenue DESC
LIMIT 10;

SELECT OrderMonth, ROUND(SUM(Revenue), 2) AS Revenue,
       ROUND(SUM(Profit), 2) AS Profit
FROM SportsSales
GROUP BY OrderMonth
ORDER BY OrderMonth;

SELECT CustomerStatus, COUNT(DISTINCT CustomerID) AS Customers,
       ROUND(SUM(Revenue), 2) AS Revenue,
       ROUND(AVG(Revenue), 2) AS AverageLineRevenue
FROM SportsSales
GROUP BY CustomerStatus
ORDER BY Revenue DESC;

SELECT SupplierName, SupplierCountry,
       ROUND(SUM(Revenue), 2) AS Revenue,
       ROUND(SUM(Profit), 2) AS Profit,
       COUNT(DISTINCT ProductID) AS Products
FROM SportsSales
GROUP BY SupplierName, SupplierCountry
ORDER BY Revenue DESC;

SELECT SupplierName, ROUND(AVG(DeliveryDays), 2) AS AverageDeliveryDays,
       COUNT(*) AS OrderLines
FROM SportsSales
WHERE DeliveryDays IS NOT NULL
GROUP BY SupplierName
ORDER BY AverageDeliveryDays;

SELECT SupplierCountry, COUNT(DISTINCT SupplierID) AS Suppliers,
       ROUND(SUM(Revenue), 2) AS Revenue
FROM SportsSales
GROUP BY SupplierCountry
ORDER BY Revenue DESC;
