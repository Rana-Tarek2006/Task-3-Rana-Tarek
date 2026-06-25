USE EcommerceAnalysis;
GO

-- View Data
SELECT * FROM Orders;

-- Orders over $500
SELECT *
FROM Orders
WHERE TotalPrice > 500;

-- Highest Value Orders
SELECT *
FROM Orders
ORDER BY TotalPrice DESC;

-- Orders per Product
SELECT Product,
       COUNT(*) AS NumberOfOrders
FROM Orders
GROUP BY Product;

-- Revenue per Product
SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM Orders
GROUP BY Product;

-- Average Order Value
SELECT Product,
       AVG(TotalPrice) AS AvgOrderValue
FROM Orders
GROUP BY Product;

-- Orders by Payment Method
SELECT PaymentMethod,
       COUNT(*) AS TotalOrders
FROM Orders
GROUP BY PaymentMethod;

-- Top Customers
SELECT CustomerID,
       SUM(TotalPrice) AS TotalSpent
FROM Orders
GROUP BY CustomerID
ORDER BY TotalSpent DESC;

-- Total Revenue
SELECT SUM(TotalPrice) AS TotalRevenue
FROM Orders;