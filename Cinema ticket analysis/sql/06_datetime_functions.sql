-- CREATE DATABASE TrialDB; --
USE TrialDB;

/*
 CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	CustomerID INT NOT NULL,
	OrderDate DATETIME2,
	DeliveryDate DATETIME2,
	SalesAmount DECIMAL
)

INSERT INTO Orders (OrderID, CustomerID, OrderDate, DeliveryDate, SalesAmount)
VALUES (102, 502, '2026-01-18 11:15','2026-01-25 16:30', 4200),
		(103, 503, '2026-02-03 08:45', '2026-02-06 12:00', 1800),
		(104, 501, '2026-02-20 15:20', '2026-03-02 10:00', 5600),
		(105, 504, '2026-03-12 13:00', '2026-03-15 09:30', 3100),
		(106, 505, '2026-04-01 10:00', '2026-04-09 17:00', 7200),
		(107, 506, '2026-04-22 12:30', '2026-04-24 11:00', 1900),
		(108, 502, '2026-05-10 09:00', '2026-05-19 15:00', 4500) 

*/

-- Task 1: Extracting date components --

-- A) The management team wants to know which year and month each order was placed --
SELECT OrderID, OrderDate, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth, DATENAME(month, OrderDate) AS MonthName
FROM Orders;

-- B) Management wants to know which days of the week customers tend to place orders --
SELECT OrderID, OrderDate, DATEPART(weekday, OrderDate) AS WeekdayNumber, DATENAME(weekday, OrderDate) AS WeekdayName
FROM Orders;

-- C) Display each order date in the format '05 January 2026'
SELECT OrderID, OrderDate, FORMAT(OrderDate, 'dd MMMM yyyy') AS FormatDate
FROM Orders;

-- D) Display the order and delivery dates without their time components --
SELECT OrderID, CAST(OrderDate AS DATE) AS OrderDatesOnly, CAST(DeliveryDate AS DATE) AS DeliveryDareOnly
FROM Orders;

-- E) Identify the calendar quarter in which each order was placed --
SELECT OrderID, OrderDate, DATEPART(QUARTER, OrderDate) AS Quarter
FROM Orders;

-- F) For every order, identify the first day of its month and the first day of its quarter --
SELECT OrderID, OrderDate, CAST(DATETRUNC(MONTH, OrderDate) AS DATE) AS FirstDayOfMonth, CAST(DATETRUNC(QUARTER, OrderDate) AS DATE) AS FirstDayOfQuarter 
FROM Orders;

-- G) Display the last calendar day of the month in which each order was placed --
SELECT OrderID, OrderDate, EOMONTH(OrderDate) AS EndOfMonth
FROM Orders;

-- H) Calculate how many days each order took to be delivered --
SELECT OrderID, DATEDIFF(DAY, OrderDate, DeliveryDate) AS DaysTillDelivery
FROM Orders;

-- I) Calculate the expected delivery date for each order, assuming a five-day delivery period --
SELECT OrderID, OrderDate, DATEADD(DAY, 5, OrderDate) AS ExpectedDeliveyDate
FROM Orders;

-- J) Convert the text value '15/12/2026' into a date value using two different approaches --
SELECT CONVERT(DATE,'15/12/2026', 103) AS DateValue

-- K) Calculate the total number of orders and total sales for each month. Sort chronologically --
SELECT MONTH(OrderDate) AS OrderMonth, SUM(SalesAmount) AS TotalSales, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY MONTH(OrderDate)
ORDER BY OrderMonth ASC;

-- L) Calculate the total number of orders and total sales for each quarter. Sort chronologically --
SELECT DATEPART(QUARTER, OrderDate) AS Quarters, SUM(SalesAmount) AS TotalSales, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY DATEPART(QUARTER, OrderDate)
ORDER BY Quarters ASC;

-- M) Find all the orders that tool more than five days to deliver. Display their order IDs, order dates, delivery dates and delivery durations. Sort from longest to shortest delivery duration --
SELECT OrderID, OrderDate, DeliveryDate, DATEDIFF(DAY, OrderDate, DeliveryDate) AS DeliveryDuration
FROM Orders
WHERE DATEDIFF(DAY, OrderDate, DeliveryDate) > 5
ORDER BY DeliveryDuration DESC;

-- N) Find all orders placed within the 30 days preceding December 16, 2026 --
SELECT *
FROM Orders
WHERE OrderDate BETWEEN CAST('2026-12-16' AS DATE) AND CAST('2026-11-16' AS DATE);

-- O) For each month, calculate the total number of orders, average delivery duration, fastest delivery duration amd longest delivery duration --
SELECT MONTH(OrderDate) AS Months, 
		COUNT(OrderID) AS TotalOrders, 
		SUM(SalesAmount) AS TotalSales, 
		AVG(DATEDIFF(DAY, OrderDate, DeliveryDate)) AS AverageDeliveryDuration,
		MIN(DATEDIFF(DAY, OrderDate, DeliveryDate)) AS MinimumDeliveryDuration,
		MAX(DATEDIFF(DAY, OrderDate, DeliveryDate)) AS MaximumDeliveryDuration
FROM Orders
GROUP BY MONTH(OrderDate);

/* Assuming a five-day delivery period, identify all delayed orders. Display the order ID,
customer ID, order date, delivery date, expected delivery date, actual delivery duration
and number of days delayed */
SELECT OrderID, 
		CustomerID, 
		OrderDate, 
		DeliveryDate, 
		DATEADD(DAY, 5, OrderDate) AS ExpectedDeliveryDate, 
		DATEDIFF(DAY, OrderDate, DeliveryDate) AS DeliveryDuration,
		DATEDIFF(DAY, OrderDate, DeliveryDate) - 5 AS Days_delayed
FROM Orders
WHERE DATEDIFF(DAY, OrderDate, DeliveryDate) > 5;

/* For each month, display the year, month name, total number of orders and total sales.
Sort chronologically */
SELECT DATENAME(MONTH, OrderDate) AS Months, 
		YEAR(OrderDate) AS Year, 
		SUM(SalesAmount) AS TotalSales, 
		COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY DATENAME(MONTH, OrderDate), YEAR(OrderDate)
ORDER BY Months ASC;

/* For each month, identify the timestamp of the first order and the last order, along with the
total number of orders */
SELECT *, CAST(OrderDate AS TIME)
FROM Orders;

/* Generate a comprehensive monthly report containing:
Month start date
Month end date
Month name
Total orders
Total sales
Average order value
Average delivery duration
Number of delayed orders (orders taking more than five days to deliver)
*/
SELECT *
FROM Orders;

SELECT CAST(DATETRUNC(MONTH, OrderDate) AS DATE) AS MonthStartDate, 
		CAST(EOMONTH(OrderDate) AS DATE) AS MonthEndDate,
		DATENAME(MONTH, OrderDate) AS MonthName,
		COUNT(OrderID) AS TotalOrders,
		SUM(SalesAmount) AS TotalSales,
		AVG(SalesAmount) AS AvgOrderValue,
		AVG(DATEDIFF(DAY, OrderDate, DeliveryDate)) AS AvgDeliveryDuration
FROM Orders
GROUP BY DATENAME(MONTH, OrderDate),
			CAST(DATETRUNC(MONTH, OrderDate) AS DATE),
			CAST(EOMONTH(OrderDate) AS DATE);