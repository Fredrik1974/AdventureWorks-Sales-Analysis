-- Database exploration
-- AdventureWorks2025

USE AdventureWorks2025;

SELECT DB_NAME() AS CurrentDatabase;

-- Explore sales orders
SELECT TOP 5 *
FROM Sales.SalesOrderHeader;

-- SalesOrderHeader
-- Relevant columns for monthly and regional sales analysis

SELECT TOP 10
    SalesOrderID,
    OrderDate,
    CustomerID,
    TerritoryID
FROM Sales.SalesOrderHeader
ORDER BY SalesOrderID;

-- Explore relevant columns in SalesOrderDetail

SELECT TOP 10
    SalesOrderID,
    SalesOrderDetailID,
    ProductID,
    OrderQty,
    UnitPrice,
    UnitPriceDiscount,
    LineTotal
FROM Sales.SalesOrderDetail
ORDER BY SalesOrderID, SalesOrderDetailID;

-- Inspect constraints in SalesOrderHeader

EXEC sys.sp_helpconstraint 'Sales.SalesOrderHeader';

-- Inspect constraints in SalesOrderDetail

EXEC sys.sp_helpconstraint 'Sales.SalesOrderDetail';

-- Explore relevant columns in Product

SELECT TOP 10
    ProductID,
    Name,
    ProductSubcategoryID
FROM Production.Product
ORDER BY ProductID;

-- Explore products with an assigned subcategory

SELECT TOP 10
    ProductID,
    Name,
    ProductSubcategoryID
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL
ORDER BY ProductID;

EXEC sys.sp_helpconstraint 'Production.Product';

-- Explore relevant columns in ProductSubcategory

SELECT
    ProductSubcategoryID,
    Name,
    ProductCategoryID
FROM Production.ProductSubcategory
ORDER BY ProductSubcategoryID;

-- Inspect constraints in ProductSubcategory

EXEC sys.sp_helpconstraint 'Production.ProductSubcategory';

-- Explore relevant columns in ProductCategory
SELECT
    ProductCategoryID,
    Name
FROM Production.ProductCategory
ORDER BY ProductCategoryID;

-- Inspect constraints in ProductCategory
EXEC sys.sp_helpconstraint 'Production.ProductCategory';

-- Explore relevant columns in SalesTerritory
SELECT
    TerritoryID,
    Name,
    CountryRegionCode,
    [Group]
FROM Sales.SalesTerritory
ORDER BY TerritoryID;

-- Inspect constraints in SalesTerritory
EXEC sys.sp_helpconstraint 'Sales.SalesTerritory';

-- Inspect column definitions for SalesOrderDetail
EXEC sys.sp_help 'Sales.SalesOrderDetail';

-- Inspect column definitions for SalesOrderHeader
EXEC sys.sp_help 'Sales.SalesOrderHeader';

-- Inspect column definitions for Product
EXEC sys.sp_help 'Production.Product';

-- Inspect the user-defined Name data type
EXEC sys.sp_help 'dbo.Name';

-- Inspect column definitions for ProductSubcategory
EXEC sys.sp_help 'Production.ProductSubcategory';

-- Inspect column definitions for ProductCategory
EXEC sys.sp_help 'Production.ProductCategory';

-- Inspect column definitions for SalesTerritory
EXEC sys.sp_help 'Sales.SalesTerritory';

-- Identify the sales data period
SELECT
    MIN(soh.OrderDate) AS FirstOrderDate,
    MAX(soh.OrderDate) AS LastOrderDate
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID;

    -- Check sales order lines without a product category
SELECT
    COUNT(*) AS UncategorizedOrderLines,
    SUM(sod.LineTotal) AS UncategorizedSales
FROM Sales.SalesOrderDetail AS sod
LEFT JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE pc.ProductCategoryID IS NULL;

-- Check sales order lines without a sales territory

SELECT
    COUNT(*) AS UnassignedOrderLines,
    SUM(sod.LineTotal) AS UnassignedSales

FROM Sales.SalesOrderDetail AS sod

INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID

LEFT JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID

WHERE st.TerritoryID IS NULL;