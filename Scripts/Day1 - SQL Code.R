### Introduction to SQL - Day 1 ###

# SQL code from website:
# sqliteonline.com

SELECT * FROM Authors;
-- single line comment
/* double line
comment */
  
  SELECT *
  FROM Bookshop_Sales;

-- 1.
SELECT bookid, authorid, publishername FROM Books;

-- 2.
SELECT *
  FROM Bookshop_Sales
LIMIT 10;

SELECT saleid, title, price
FROM Bookshop_Sales
ORDER BY price DESC;

-- 3.
-- 1)
SELECT bookid, title, authorid, pages
FROM Books
ORDER BY pages ASC
LIMIT 10;
-- banana slug

-- 2)
SELECT bookid, title, authorid, pages
FROM Books
ORDER BY pages DESC
LIMIT 10;
-- The Life and Times

-- 3)
SELECT bookid, title, authorid, pages
FROM Books
ORDER BY title ASC
LIMIT 10;
-- alphabetical order

SELECT *
  FROM Books
ORDER BY authorid ASC, pages DESC;
-- pages is second order

-- 4.
-- 1)
SELECT bookid, title, authorid, pages
FROM Books
ORDER BY pages DESC
LIMIT 10;

SELECT DISTINCT bookid
FROM Books;

-- 5.
-- 1)
SELECT *
  FROM Books
ORDER BY listprice;

-- 2)
SELECT DISTINCT listprice
FROM Books
ORDER BY listprice;
-- problem is duplicates

-- 3)
SELECT DISTINCT listprice, authorid
FROM Books
ORDER BY listprice;


SELECT
customername AS ABC, -- alias for CustomerName
title,
authorname AS XYZ -- alias for AuthorName
FROM Bookshop_Sales;

-- 6.
SELECT
title AS BookTitle,
authorid,
publishername AS Publisher
FROM Books;


SELECT COUNT(*) AS NumberOfSaleLines
FROM Bookshop_Sales;

SELECT COUNT(DISTINCT customerid)
FROM Bookshop_Sales;

SELECT COUNT(DISTINCT customername) -- use ID, cuz ID number is unique
FROM Bookshop_Sales;


-- 7.
-- 1) 
SELECT COUNT(bookid)
FROM Books;

-- 2)
SELECT COUNT(*)
FROM Books;

-- 3)
SELECT COUNT(DISTINCT publishername)
FROM Books;



SELECT
SaleID,
Qty,
Price,
Qty * Price AS LineTotal
FROM Bookshop_Sales;


SELECT
SaleID,
Qty,
Price,
ROUND(Qty * Price, 1) AS LineTotal -- round to 1 decimal
FROM Bookshop_Sales;


SELECT
Title,
UPPER(Title) AS TitleUpper,
LENGTH(Title) AS TitleLength
FROM Bookshop_Sales;


SELECT
SaleID,
Qty,
Price,
ROUND(Qty * Price, 1) AS LineTotal, -- round to 1 decimalAuthors
title,
UPPER(Title) AS TITLE,
LENGTH(Title) AS TitleLength
FROM Bookshop_Sales;


-- Challenge 1
SELECT title, listprice,
ROUND(listprice * 0.9, 2) AS DiscountPrice
FROM Books
ORDER BY DiscountPrice DESC
LIMIT 10;

-- Challenge 2
SELECT title, listprice, pages,
ROUND(listprice/pages, 3) AS PricePerPage
FROM Books
ORDER BY PricePerPage DESC
LIMIT 10;

-- Challenge 3
SELECT title,
UPPER(Title) AS TitleUpper,
LENGTH(Title) AS TitleLength,
SUBSTRING(title, 1, 15) AS ShortTitle
FROM Books
LIMIT 10;

-- Challenge 4
SELECT authorid, FirstName, LastName,
CONCAT(firstname, ' ', lastname) AS AuthorName
FROM Authors
ORDER BY lastname
LIMIT 10;

-- Challenge 5
SELECT bookid, 
SUBSTRING(format, 1, 3) AS FormatCode,
ROUND(listprice, 0) AS RoundPrice,
pages
FROM Books
ORDER BY pages DESC
LIMIT 10;


SELECT SaleID,
Qty
FROM Bookshop_Sales
WHERE Qty >= 2;

SELECT *
  FROM Bookshop_Sales
WHERE CustomerID = 'C0248';


-- 8)
SELECT saleid, bookid, price
FROM SaleItems
WHERE price <= 8.00
Order BY price DESC;

SELECT *
  FROM Customers
WHERE firstname = 'John';


SELECT SaleID,
Qty,
Price
FROM Bookshop_Sales
WHERE 1=1
AND Qty >= 2
AND Price > 10.00;

-- 9)
SELECT
saleid,
(qty * price) AS LineTotal
FROM SaleItems
WHERE Qty >= 3
AND (qty * price) >= 40;

SELECT *
  From Customers
WHERE city = 'London'
AND loyaltylevel = 'Gold';


SELECT SaleID,
CustomerID,
Title,
Qty
FROM Bookshop_Sales
WHERE CustomerID = 'C0248'
OR CustomerID = 'C0196';


-- 10)
SELECT
saleid,
qty
FROM SaleItems
WHERE Qty = 1
OR Qty = 2;


SELECT SaleID,
Title,
Qty,
Price
FROM Bookshop_Sales
WHERE NOT Qty >= 2; -- equivalent to Qty < 2



-- 11)
SELECT *
  From Customers
WHERE NOT city = 'London'
AND NOT loyaltylevel = 'Gold';



SELECT SaleID,
Title,
Price
FROM Bookshop_Sales
WHERE Price BETWEEN 10.00 AND 20.00;

-- 12)
-- 1)
SELECT saleid,
qty
FROM SaleItems
WHERE qty BETWEEN 2 and 5;

-- 2)
SELECT saleid,
qty
FROM SaleItems
WHERE qty BETWEEN 3 and 4;



SELECT SaleID,
CustomerID,
Title
FROM Bookshop_Sales
WHERE CustomerID IN ('C0248', 'C0196', 'C0022');

-- 13)
SELECT
customerid,
city,
loyaltylevel,
firstname
FROM Customers
WHERE city IN ('London', 'Liverpool', 'Manchester')
AND loyaltylevel IN ('Gold', 'Platinum')
AND firstname = 'John';


SELECT SaleID,
Title
FROM Bookshop_Sales
WHERE Title LIKE 'The%';


/* For a starting pattern match we use LIKE ‘xxx%’ (replace
xxx with the pattern). For ending use LIKE ‘%xxx’ and for containing a
pattern use LIKE ‘%xxx%’.*/

-- 14)
SELECT firstname, email
FROM Customers
WHERE firstname LIKE 'G%'
AND NOT email LIKE '%@example.com';


SELECT *
  FROM Bookshop_Sales
WHERE Qty IS NULL;

SELECT *
  FROM Bookshop_Sales
WHERE Qty IS NOT NULL;

-- 15)
SELECT *
  FROM SaleItems
WHERE qty IS NULL
ORDER by price DESC;