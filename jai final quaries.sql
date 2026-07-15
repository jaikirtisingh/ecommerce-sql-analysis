 -- sabhi customer ka name aur city 
SELECT  name ,City FROM customers;
 
 
 -- electronics category ke product diplay
SELECT * FROM products WHERE CategoryID=1;


-- 5000 se jyada vale product display
SELECT *FROM products WHERE  Price>5000;


-- sabse badha product kon sa hai
SELECT*FROM ProductS ORDER BY Price DESC LIMIT 1; 


-- mumbai ke customer 
SELECT * FROM customers WHERE City = 'Mumbai';

-- orders ko highest ammount ko sort kro 
SELECT * FROM orders ORDER BY TotalAmount DESC;

-- order ke sath customer name (join )
SELECT o.OrderID, c.Name, o.TotalAmount
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID;

-- har cutomer ka total spend 
SELECT c.Name, SUM(o.TotalAmount) AS TotalSpent
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
GROUP BY c.Name
ORDER BY TotalSpent DESC;


-- sabse jyada bikne vala product 
SELECT p.ProductName, SUM(oi.Quantity) AS TotalSold
FROM order_items oi
JOIN products p ON oi.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC
LIMIT 5;



-- har category ka total revenue
SELECT c.CategoryName, SUM(oi.SubTotal) AS TotalRevenue
FROM order_items oi
JOIN products p ON oi.ProductID = p.ProductID
JOIN categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC;


-- top3 best-selling products (window function )
SELECT ProductName, TotalSold FROM (
    SELECT p.ProductName, SUM(oi.Quantity) AS TotalSold,
    RANK() OVER (ORDER BY SUM(oi.Quantity) DESC) AS ranking
    FROM order_items oi
    JOIN products p ON oi.ProductID = p.ProductID
    GROUP BY p.ProductName
) ranked
WHERE ranking <= 3;


-- har customer ka running total spend (window funtion)
SELECT c.Name, o.OrderDate, o.TotalAmount,
SUM(o.TotalAmount) OVER (PARTITION BY c.Name ORDER BY o.OrderDate) AS RunningTotal
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID;

-- CTC se top 2 revenue categories
WITH CategoryRevenue AS (
    SELECT c.CategoryName, SUM(oi.SubTotal) AS Revenue
    FROM order_items oi
    JOIN products p ON oi.ProductID = p.ProductID
    JOIN categories c ON p.CategoryID = c.CategoryID
    GROUP BY c.CategoryName
)
SELECT * FROM CategoryRevenue
ORDER BY Revenue DESC
LIMIT 2;

-- months _ wise total revenue
SELECT MONTH(OrderDate) AS Month, SUM(TotalAmount) AS Revenue
FROM orders
GROUP BY MONTH(OrderDate)
ORDER BY Month;









