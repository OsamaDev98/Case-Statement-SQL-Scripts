USE SalesDB;

/*
	Create report showing total sales for each of the following categories:
	High (sales over 50), Medium (sales 21-50), and Low (sales 20 or less)
	Sort the categories from highest sales to lowest.
*/
SELECT
	SalesCategory,
	SUM(Sales) AS TotalSales
FROM
	(
	SELECT
		ProductID,
		Sales,
		CASE
			WHEN Sales > 50 THEN 'High'
			WHEN Sales > 20 THEN 'Medium'
			ELSE 'Low'
		END AS SalesCategory
	FROM
		Sales.Orders
	)t
GROUP BY
	SalesCategory
ORDER BY
	TotalSales DESC;

-- Retrieve employee details with gender displayed as full text.
SELECT
	EmployeeID,
	FirstName,
	LastName,
	Gender,
	CASE
		WHEN Gender = 'M' THEN 'Male'
		WHEN Gender = 'F' THEN 'FeMale'
		ELSE 'Not Avaliable'
	END AS GenderFullText
FROM
	Sales.Employees;

-- Retrieve customers details with abbreviated country code.
SELECT
	DISTINCT Country
FROM Sales.Customers;

SELECT
	CustomerID,
	FirstName,
	LastName,
	Country,
	CASE
		WHEN Country = 'Germany' THEN 'DE'
		WHEN Country = 'USA' THEN 'US'
		ELSE 'N/A'
	END AS ShortCountry,
	CASE Country
		WHEN 'Germany' THEN 'DE'
		WHEN 'USA' THEN 'US'
		ELSE 'N/A'
	END AS ShortCountry2
FROM
	Sales.Customers;

/*
	Find the average scores of customers and treat Nulls as 0
	Additionally provide details such CustomerID and LastName.
*/
SELECT
	CustomerID,
	FirstName,
	LastName,
	Score,
	AVG(
		CASE
			WHEN Score IS NULL THEN 0
			ELSE Score
		END
		) OVER() AvgScore
FROM
	Sales.Customers;

-- Count how many times each customer has made an order with sales greater than 30
SELECT
	CustomerID,
	SUM(
		CASE
			WHEN SALES > 30 THEN 1
			ELSE 0
		END
	) AS TotalOrdersHighSales,
	COUNT(*) AS TotalOrders
FROM
	Sales.Orders
GROUP BY
	CustomerID
ORDER BY
	CustomerID;





