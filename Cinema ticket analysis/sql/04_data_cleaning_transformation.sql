/* Before data can be analysed, it must first go through a cleaning process to make sure that
no misinformation happens upstream. Sql provides tools and functions to clean and prepare the data for better analysis qualities */

-- We shall start with string functions. These perform string manipulations--

USE SalesDB

SELECT *
FROM customers;

-- Nested functions: a function within another function. Ones output becomes the others input. Execution begins from the innermost function and ends with the outermost function--
SELECT first_name, last_name, UPPER(CONCAT(first_name, ' ', last_name)) AS customer_full_name
FROM customers;

SELECT first_name, LEN(first_name) AS length, LEFT(first_name, 2) as First_two_char
FROM customers;

SELECT OrderDate, ShipDate, CreationTime
FROM Sales.Orders;

SELECT CreationTime, DAY(CreationTime) AS the_year
From Sales.Orders;