USE AdventureWorks2025;

-- Validation 1: Calculate independent total sales

SELECT
    SUM(LineTotal) AS ReferenceTotalSales
FROM Sales.SalesOrderDetail;

-- Validation 2: Verify unique customers in Southwest

SELECT
    COUNT(*) AS OrderLines,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomers

FROM Sales.SalesOrderHeader AS soh

INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID

WHERE soh.TerritoryID = 4;

-- Inspect existing indexes in SalesOrderHeader
EXEC sys.sp_helpindex 'Sales.SalesOrderHeader';

-- Inspect existing indexes in SalesOrderDetail
EXEC sys.sp_helpindex 'Sales.SalesOrderDetail';