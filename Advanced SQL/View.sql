-- Find the running total of sales for each month

CREATE VIEW Sales.V_Monthly_Summary AS 
(
	SELECT 
		DATETRUNC(month, OrderDate) OrderMonth,
		SUM(Sales) TotalSales,
		COUNT(OrderID) TotalOrders,
		SUM(Quantity) TotalQuantities
	FROM Sales.Orders
	GROUP BY DATETRUNC(month, OrderDate)
)


-- Accessing the view
SELECT
*
FROM Sales.V_Monthly_Summary

-- Deleting the view
-- DROP VIEW Sales.V_Monthly_Summary