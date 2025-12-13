### Introduction to SQL - Day 1 ###

# SQL code from website:
# sqliteonline.com

SELECT
SUM(Qty) AS TotalQtySold,
AVG(Price) AS AveragePrice,
MIN(Price) AS MinPrice,
MAX(Price) AS MaxPrice
FROM Bookshop_Sales;

-- 16)
-- 1)
SELECT * FROM SaleItems;

-- 2)
SELECT 
SUM(qty * price) AS Revenue
FROM SaleItems;

-- 3)
SELECT
MIN(LENGTH(firstname)) AS ShortestNameL,
MAX(LENGTH(firstname)) AS LongestNameL
FROM Customers;


SELECT
CustomerID,
COUNT(*) AS NumberOfSaleLines,
SUM(Qty * Price) AS TotalSpent
FROM Bookshop_Sales
GROUP BY CustomerID
ORDER BY TotalSpent DESC;

-- 17)
-- 1)
SELECT * FROM SaleItems
ORDER By bookid;

SELECT
saleid,
qty,
SUM(qty) AS TotalQty,
SUM(Qty * Price) AS ValueOfSales
FROM SaleItems
GROUP BY saleid
ORDER BY ValueOfSales DESC;

-- 2)
SELECT * FROM Customers;

SELECT
City,
COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY City;



SELECT
CustomerID,
SaleDate,
SUM(Qty) AS TotalQty,
SUM(Qty * Price) AS TotalSpent
FROM Bookshop_Sales
GROUP BY CustomerID, SaleDate;


-- 18)
-- 1, 2)
SELECT * FROM Customers;

SELECT
city,
loyaltylevel,
COUNT(*) As NumberOfCustomers
FROM Customers
GROUP BY city, loyaltylevel
ORDER BY City, LoyaltyLevel;



SELECT
CustomerID,
SUM(Qty * Price) AS TotalSpent
FROM Bookshop_Sales
WHERE Price >= 10 -- filter rows first
GROUP BY CustomerID
HAVING SUM(Qty * Price) > 100 -- then filter groups
ORDER BY TotalSpent DESC;

SELECT
CustomerID,
SUM(Qty * Price) AS TotalSpent
FROM Bookshop_Sales
WHERE Price > 10 -- filter rows first
GROUP BY CustomerID
HAVING TotalSpent > 100 -- then filter groups
ORDER BY TotalSpent DESC;


-- G1)
-- 1)
SELECT * FROM Books;

SELECT
publishername,
--bookid,
COUNT(*) AS TotalBooksPub
FROM Books
GROUP BY publishername
ORDER BY TotalBooksPub DESC;

-- 2)
SELECT
publishername,
AVG(listprice) AS AVGlistprice
FROM Books
GROUP BY publishername
ORDER BY AVGlistprice DESC;

-- 3)
SELECT
publishername,
COUNT(*) AS TotalBooksPub,
ROUND(AVG(listprice), 2) AS AVGlistprice
FROM Books
GROUP BY publishername
ORDER BY AVGlistprice DESC;

-- G2)
-- 1, 2)
SELECT * FROM SaleItems;

SELECT
saleid,
qty,
SUM(qty) AS TotalQty,
SUM(Qty * Price) AS totalValue
FROM SaleItems
GROUP BY saleid
--HAVING totalValue >= 60 -- No bueno
HAVING SUM(Qty * Price) >= 60 
ORDER BY totalValue DESC;

-- G3)
-- 1)
SELECT * FROM Customers;

SELECT
city,
loyaltylevel,
COUNT(*) As NumberOfCustomers
FROM Customers
GROUP BY city, loyaltylevel
ORDER BY City, LoyaltyLevel;

-- 2, 3)
SELECT
city,
loyaltylevel,
COUNT(*) As NumberOfCustomers
FROM Customers
WHERE city IN ('London', 'Manchester', 'Liverpool')
GROUP BY city, loyaltylevel
--HAVING NumberOfCustomers >= 5;
HAVING COUNT(*) >= 5;
--HAVING loyaltylevel IN ('Bronze', 'Gold');


-- G4)
SELECT
SaleID,
SUM(Qty * Price) AS TotalValue
FROM SaleItems
--WHERE SUM(Qty * Price) > 100
GROUP BY SaleID
HAVING SUM(Qty * Price) > 100;


SELECT
b.BookID,
b.Title
FROM Books AS b;

SELECT
b.BookID,
b.Title,
b.ListPrice
FROM Books AS b
WHERE b.ListPrice > 20.00
ORDER BY b.Title;

-- 20)
-- 1) 
SELECT
c.FirstName,
c.LastName,
c.City
FROM Customers AS c
WHERE c.City IN ('London')
ORDER BY c.LastName;

-- 2)
SELECT
si.*,
si.qty * si.price
FROM SaleItems AS si;


SELECT * FROM Books;
SELECT * FROM Authors;

SELECT
b.BookID,
b.Title,
a.FirstName,
a.LastName
FROM Books AS b
INNER JOIN Authors AS a ON b.AuthorID = a.AuthorID;


-- 21)
SELECT * FROM Sales;
SELECT * FROM Customers;

SELECT
s.SaleID,
s.SaleDate,
--	s.CustomerID,
c.FirstName,
c.LastName
FROM Sales 	AS s
INNER JOIN Customers AS c ON s.CustomerID = c.CustomerID;



SELECT * FROM SaleItems;
SELECT * FROM Books;
SELECT * FROM Authors;

SELECT
b.title,
b.BookID,
--  b.AuthorID,
a.FirstName,
a.LastName,
s.SaleID,
s.Qty,
s.Price
FROM Books 		AS b
INNER JOIN Authors AS a ON b.AuthorID = a.AuthorID
INNER JOIN SaleItems AS s ON b.BookID = s.BookID;



-- 22)
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM SaleItems;

SELECT
s.SaleID,
s.SaleDate,
s.CustomerID,
c.FirstName,
c.LastName,
si.BookID,
si.Qty,
si.Price
FROM Sales      AS s
INNER JOIN Customers AS c ON s.CustomerID = c.CustomerID
INNER JOIN SaleItems AS si ON s.SaleID = si.SaleID;


SELECT
a.AuthorID,
a.FirstName,
a.LastName,
b.BookID,
b.Title
FROM Authors AS a
LEFT JOIN Books AS b ON a.AuthorID = b.AuthorID
ORDER by a.AuthorID;


-- 23)
SELECT * FROM Sales;
SELECT * FROM Customers;

SELECT
s.SaleID,
s.SaleDate,
s.CustomerID,
c.FirstName,
c.LastName
FROM Customers AS c    
LEFT JOIN Sales AS s ON c.CustomerID = s.CustomerID 
ORDER BY c.LastName, c.FirstName, s.SaleDate;



SELECT
a.AuthorID,
a.FirstName,
a.LastName,
b.BookID,
b.Title
FROM Authors AS a
LEFT JOIN Books AS b ON a.AuthorID = b.AuthorID
WHERE b.BookID IS NULL;


-- 24)
--SELECT * FROM Sales; -- SaleID
SELECT * FROM SaleItems; -- saleID, BookID, Qty
SELECT * FROM Books; -- bookID, title
--SELECT * FROM Bookshop_Sales; 

SELECT
b.BookID,
b.title,
--    si.SaleID,
SUM(si.Qty) AS TotalQuant
FROM Books AS b
LEFT JOIN SaleItems AS si ON b.BookID = si.BookID
GROUP by b.BookID, b.Title
ORDER BY TotalQuant DESC;



SELECT *
  FROM Sales
WHERE SaleDate >= '2023-01-01'
AND SaleDate < '2023-01-31'
ORDER BY SaleDate;


-- 25)
SELECT * FROM Books;

SELECT *
  FROM Books
WHERE publicationdate < '1990-01-01'
--AND SaleDate < '2023-01-31'
ORDER BY publicationdate DESC;

SELECT *
  FROM Books
WHERE publicationdate IS NULL;

SELECT
COUNT(*) AS NumberOfBooks
FROM Books
WHERE publicationdate BETWEEN '1930-01-01' and '1940-12-31'
--WHERE publicationdate <= '1940-12-31'
--AND publicationdate >= '1930-01-01'
ORDER BY publicationdate DESC;



strftime('%Y', DateColumn) -- year (e.g. '1937')
strftime('%m', DateColumn) -- month (e.g. '05')
strftime('%d', DateColumn) -- day (e.g. '12')


-- 26)
SELECT * FROM Customers;

SELECT
strftime('%Y', DateColumn) -- year (e.g. '1937')



SELECT
Title,
ListPrice,
CASE
WHEN ListPrice < 10 THEN 'Budget'
WHEN ListPrice BETWEEN 10 AND 20 THEN 'Standard'
ELSE 'Premium'
END AS PriceBand
FROM Books;

-- 27)
SELECT * FROM Customers;

SELECT
firstname,
lastname,
loyaltylevel,
CASE
WHEN loyaltylevel IN ('Gold', 'Platinum') THEN 'VIP'
ELSE 'Regular'
END AS CustomerType
FROM Customers
ORDER BY CustomerType DESC, lastname, firstname;


SELECT
CASE
WHEN ListPrice < 10 THEN 'Budget'
WHEN ListPrice BETWEEN 10 AND 20 THEN 'Standard'
ELSE 'Premium'
END AS PriceBand,
COUNT(*) AS NumberOfBooks
FROM Books
GROUP BY PriceBand
ORDER BY PriceBand;

SELECT 
bookid,
title,
listprice
FROM Books
WHERE listprice > (
  SELECT AVG(listprice)
  FROM Books
)
ORDER BY ListPrice;


-- 28)
SELECT
SaleID,
BookID,
Qty,
Price
FROM SaleItems
WHERE Qty > (
  SELECT AVG(qty)
  FROM SaleItems
)
ORDER BY Qty;



SELECT
a.AuthorID,
a.FirstName,
a.LastName
FROM Authors AS a
WHERE a.AuthorID IN (
  SELECT b.AuthorID
  FROM Books AS b
  WHERE b.PublicationDate >= '2000-01-01'
);

SELECT
b.AuthorID,
b.Title,
a.AuthorID,
a.FirstName,
a.LastName
FROM Books AS B
INNER JOIN Authors AS a ON b.AuthorID = a.AuthorID
WHERE b.PublicationDate >= '2000-01-01';



SELECT
sale_summary.SaleID,
sale_summary.TotalQty,
sale_summary.TotalRevenue
FROM (
  SELECT
  SaleID,
  SUM(Qty) AS TotalQty,
  SUM(Qty * Price) AS TotalRevenue
  FROM SaleItems
  GROUP BY SaleID
) AS sale_summary
WHERE sale_summary.TotalRevenue > 100
ORDER BY sale_summary.TotalRevenue DESC;


WITH SaleSummary AS (
  SELECT
  SaleID,
  SUM(Qty) AS TotalQty,
  SUM(Qty * Price) AS TotalRevenue
  FROM SaleItems
  GROUP BY SaleID
)
SELECT
SaleID,
TotalQty,
TotalRevenue
FROM SaleSummary
WHERE TotalRevenue > 100
ORDER BY TotalRevenue DESC;

