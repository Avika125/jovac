-- NAME: Avika Gupta
-- EMAIL: avika2875@gmail.com
-- Schema to Use: Northwind 01 (Practice 02)


-- 1. Find the total number of products in each category. Sort the results by the total number of products, in descending order. 

SELECT CategoryName, COUNT(*) as TotalProducts
FROM Products
JOIN Categories ON Products.CategoryID = Categories.CategoryID
GROUP BY CategoryName
ORDER BY TotalProducts DESC;

-- 2. Show the total number of customers per Country and City. 
SELECT Country, City, COUNT(*) as TotalCustomers
FROM Customers
GROUP BY Country, City
ORDER BY Country, City;

-- 3. What products do we have in our inventory that should be reordered? 
-- (UnitsInStock Plus UnitsOnOrder is less than or equal to the ReorderLevel) 
-- Do not Include Discontinued Products. Order by productid

SELECT ProductID, ProductName
FROM Products
WHERE (UnitsInStock + UnitsOnOrder) <= ReorderLevel
AND Discontinued = 0
ORDER BY ProductID;

-- 4.A salesperson for Northwind is going on a business trip to visit customers. 
-- He needs a list of all customers, sorted by region, alphabetically. 
-- However, he wants the customers with no region (null in the Region field) to be at the end, 
-- instead of at the top, where you’d normally find the null values. Within the same region, companies should be sorted by CustomerID. 
SELECT CustomerID, CompanyName, Region
FROM Customers
ORDER BY CASE WHEN Region IS NULL THEN 1 ELSE 0 END, Region, CustomerID;


-- 5.Some of the countries we ship to have very high freight charges. 
-- We'd like to investigate some more shipping options for our customers, to be able to offer them lower freight charges. 
-- Return the three ship countries with the highest average freight overall, in descending order by average freight. 
SELECT ShipCountry, AVG(Freight) as AverageFreight
FROM Orders
GROUP BY ShipCountry
ORDER BY AverageFreight DESC
LIMIT 3;


-- 6.Return the three ship countries with the highest average freight overall. 
-- Only for the orders from the year 2015. 
SELECT ShipCountry, AVG(Freight) as AverageFreight
FROM Orders
WHERE OrderDate >= '2015-01-01' AND OrderDate < '2016-01-01'
GROUP BY ShipCountry
ORDER BY AverageFreight DESC
LIMIT 3;


-- 7.Get the three ship countries with the highest average freight charges. 
-- We want to use the last 12 months of order data, using as the end date the last OrderDate in Orders. 
DECLARE @LastOrderDate DATE = (SELECT MAX(OrderDate) FROM Orders);
SELECT ShipCountry, AVG(Freight) as AverageFreight
FROM Orders o
WHERE o.orderdate BETWEEN (
SELECT MAX(orderdate) - INTERVAL '12 months'
FROM orders)
AND (
SELECT MAX(orderdate)
FROM orders)
GROUP BY ShipCountry
ORDER BY AverageFreight DESC
LIMIT 3;

-- 8.We're are building empolyee report. Show Employee and Quantity of each Product that he has sold. 
-- Sort by Employee Full Name, and Product Name 

SELECT 
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeFullName ,
    P.ProductName,
    SUM(OD.Quantity) AS TotalQuantitySold 
FROM 
    Orders O
JOIN 
    [Order Details] OD ON O.OrderID = OD.OrderID
JOIN 
    Employees E ON O.EmployeeID = E.EmployeeID
JOIN 
    Products P ON OD.ProductID = P.ProductID
GROUP BY 
    E.FirstName, E.LastName, P.ProductName
ORDER BY 
    EmployeeFullName, P.ProductName;



-- 9.There are some customers who have never actually placed an order. Show these customers.
SELECT CustomerID, CompanyName
FROM Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM Orders);