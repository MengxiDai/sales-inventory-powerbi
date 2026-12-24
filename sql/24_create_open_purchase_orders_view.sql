-- Creates one open-purchase-order row from the validated line view.
-- User text confirmation on 2026-10-19: view created; validation counts 2, 2, 9.
-- Confirmed order line/product counts: 2073 = 6/6; 2074 = 3/3.
-- No new result screenshot; see docs/07-purchasing-data-model.md.
USE WideWorldImporters;
GO

CREATE OR ALTER VIEW dbo.vw_OpenPurchaseOrders
AS
SELECT
    PurchaseOrderID,
    OrderSupplierID,
    OrderSupplierName,
    OrderDate,
    ExpectedDeliveryDate,
    COUNT(*) AS OpenLineCount,
    COUNT(DISTINCT StockItemID) AS ProductsWithOpenOrders
FROM dbo.vw_OpenPurchaseLines
GROUP BY
    PurchaseOrderID,
    OrderSupplierID,
    OrderSupplierName,
    OrderDate,
    ExpectedDeliveryDate;
GO

SELECT
    COUNT(*) AS OpenPurchaseOrderCount,
    COUNT(DISTINCT PurchaseOrderID) AS DistinctOrderCount,
    SUM(OpenLineCount) AS OpenLineCount
FROM dbo.vw_OpenPurchaseOrders;

SELECT
    PurchaseOrderID,
    OrderSupplierName,
    ExpectedDeliveryDate,
    OpenLineCount,
    ProductsWithOpenOrders
FROM dbo.vw_OpenPurchaseOrders
ORDER BY PurchaseOrderID;
