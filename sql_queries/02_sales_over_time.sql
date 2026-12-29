-- Analysis 2: Monthly sales over time

USE AdventureWorks2025;

SELECT
    DATEFROMPARTS(
        YEAR(soh.OrderDate),
        MONTH(soh.OrderDate),
        1
    ) AS SalesMonth,

    SUM(sod.LineTotal) AS TotalSales

FROM Sales.SalesOrderHeader AS soh

INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID

GROUP BY
    YEAR(soh.OrderDate),
    MONTH(soh.OrderDate)

ORDER BY
    SalesMonth ASC;