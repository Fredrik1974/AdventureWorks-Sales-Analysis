-- Analysis 1: Sales by product category

USE AdventureWorks2025;

SELECT
    COALESCE(pc.Name, N'Saknar kategori') AS ProductCategory,
    SUM(sod.LineTotal) AS TotalSales,
    SUM(sod.OrderQty) AS TotalQuantity

FROM Sales.SalesOrderDetail AS sod

LEFT JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID

LEFT JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID

LEFT JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID

GROUP BY
    pc.ProductCategoryID,
    pc.Name

ORDER BY
    TotalSales DESC;