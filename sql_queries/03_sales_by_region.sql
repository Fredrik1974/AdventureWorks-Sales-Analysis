-- Analysis 3: Sales and unique customers by region

USE AdventureWorks2025;

SELECT
    COALESCE(st.Name, N'Saknar region') AS SalesRegion,
    SUM(sod.LineTotal) AS TotalSales,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomers,
    SUM(sod.LineTotal) /
        NULLIF(COUNT(DISTINCT soh.CustomerID), 0)
        AS SalesPerCustomer

FROM Sales.SalesOrderDetail AS sod

INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID

LEFT JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID

GROUP BY
    st.TerritoryID,
    st.Name

ORDER BY
    TotalSales DESC;