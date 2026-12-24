-- Sales model preparation: create three views, then run three validation queries.
-- Run the entire file in SSMS. Source tables are not modified.
-- View creation and baseline validation are recorded in the development handoff.
-- See docs/portfolio/VALIDATION.md for evidence and verification scope.
USE WideWorldImporters;
GO

-- Fact: one row per invoice detail line. Preserve stored signs and document type.
CREATE OR ALTER VIEW dbo.vw_SalesLines
AS
SELECT
    invoice_line.InvoiceLineID,
    invoice_line.InvoiceID,
    invoice_header.InvoiceDate,
    invoice_header.CustomerID,
    invoice_line.StockItemID,
    invoice_header.IsCreditNote,
    invoice_line.Description AS InvoiceLineDescription,
    invoice_line.Quantity,
    invoice_line.UnitPrice,
    invoice_line.TaxRate,
    invoice_line.TaxAmount,
    invoice_line.ExtendedPrice - invoice_line.TaxAmount AS AmountExcludingTax,
    invoice_line.ExtendedPrice AS AmountIncludingTax,
    invoice_line.LineProfit
FROM Sales.InvoiceLines AS invoice_line
INNER JOIN Sales.Invoices AS invoice_header
    ON invoice_line.InvoiceID = invoice_header.InvoiceID;
GO

-- Customer lookup: current names, one row per sales customer.
CREATE OR ALTER VIEW dbo.vw_SalesCustomers
AS
SELECT
    CustomerID,
    CustomerName
FROM Sales.Customers;
GO

-- Product lookup: current names, one row per stock item.
CREATE OR ALTER VIEW dbo.vw_SalesProducts
AS
SELECT
    StockItemID,
    StockItemName
FROM Warehouse.StockItems;
GO

-- Check 1: compare the fact population and monetary totals to the verified baseline.
-- Expected: 228265 lines, 228265 distinct lines, 70510 invoices;
-- net 172261341.20, tax 25782098.25, gross 198043439.45, line profit 85729180.90.
SELECT
    COUNT(*) AS SalesLineCount,
    COUNT(DISTINCT InvoiceLineID) AS DistinctLineCount,
    COUNT(DISTINCT InvoiceID) AS InvoiceCount,
    SUM(AmountExcludingTax) AS AmountExcludingTax,
    SUM(TaxAmount) AS TaxAmount,
    SUM(AmountIncludingTax) AS AmountIncludingTax,
    SUM(LineProfit) AS LineProfit
FROM dbo.vw_SalesLines;

-- Check 2: each lookup must have one row per ID. Product baseline: 227 rows.
SELECT
    'SalesCustomers' AS LookupName,
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CustomerID) AS DistinctIDs
FROM dbo.vw_SalesCustomers
UNION ALL
SELECT
    'SalesProducts',
    COUNT(*),
    COUNT(DISTINCT StockItemID)
FROM dbo.vw_SalesProducts;

-- Check 3: all fact rows should find a customer and a product. Expected: zero/zero.
SELECT
    COALESCE(SUM(CASE WHEN customer.CustomerID IS NULL
        THEN 1 ELSE 0 END), 0) AS MissingCustomerCount,
    COALESCE(SUM(CASE WHEN product.StockItemID IS NULL
        THEN 1 ELSE 0 END), 0) AS MissingProductCount
FROM dbo.vw_SalesLines AS sales_line
LEFT JOIN dbo.vw_SalesCustomers AS customer
    ON sales_line.CustomerID = customer.CustomerID
LEFT JOIN dbo.vw_SalesProducts AS product
    ON sales_line.StockItemID = product.StockItemID;
