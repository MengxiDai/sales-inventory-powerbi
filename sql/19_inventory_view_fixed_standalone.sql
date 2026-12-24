-- Corrected standalone version: 2026-10-18.
-- Paste the WHOLE file into a new empty SSMS query window and execute all of it.
USE [WideWorldImporters];
GO

SELECT DB_NAME() AS CurrentDatabase;
GO

CREATE OR ALTER VIEW dbo.vw_InventoryOverview
AS
WITH outstanding AS (
    SELECT
        po_line.StockItemID,
        SUM(
            (po_line.OrderedOuters - po_line.ReceivedOuters)
            * item.QuantityPerOuter
        ) AS OutstandingUnits
    FROM Purchasing.PurchaseOrderLines AS po_line
    INNER JOIN Warehouse.StockItems AS item
        ON po_line.StockItemID = item.StockItemID
    INNER JOIN Purchasing.PurchaseOrders AS po_header
        ON po_line.PurchaseOrderID = po_header.PurchaseOrderID
    WHERE po_line.IsOrderLineFinalized = 0
      AND po_header.IsOrderFinalized = 0
      AND po_line.OrderedOuters > po_line.ReceivedOuters
    GROUP BY po_line.StockItemID
)
SELECT
    h.StockItemID,
    product.StockItemName,
    supplier.SupplierName AS UsualSupplierName,
    h.QuantityOnHand,
    h.ReorderLevel,
    h.TargetStockLevel,
    COALESCE(outstanding.OutstandingUnits, 0) AS OutstandingUnits,
    CASE
        WHEN h.QuantityOnHand < h.ReorderLevel
            THEN 'Below reorder level'
        ELSE 'At or above reorder level'
    END AS StockStatus
FROM Warehouse.StockItemHoldings AS h
INNER JOIN Warehouse.StockItems AS product
    ON h.StockItemID = product.StockItemID
INNER JOIN Purchasing.Suppliers AS supplier
    ON product.SupplierID = supplier.SupplierID
LEFT JOIN outstanding
    ON h.StockItemID = outstanding.StockItemID;
GO

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT StockItemID) AS DistinctProductCount,
    SUM(CASE WHEN StockStatus = 'Below reorder level' THEN 1 ELSE 0 END)
        AS LowStockProductCount,
    SUM(CASE WHEN OutstandingUnits = 0 THEN 1 ELSE 0 END)
        AS ProductsWithNoOutstanding
FROM dbo.vw_InventoryOverview;

SELECT
    COUNT(*) AS OpenPurchaseLineCount,
    COALESCE(SUM(
        CASE WHEN po_line.PackageTypeID <> item.OuterPackageID THEN 1 ELSE 0 END
    ), 0) AS PackagingMismatchCount,
    COALESCE(SUM(
        CASE WHEN item.QuantityPerOuter <= 0 THEN 1 ELSE 0 END
    ), 0) AS InvalidConversionCount
FROM Purchasing.PurchaseOrderLines AS po_line
INNER JOIN Warehouse.StockItems AS item
    ON po_line.StockItemID = item.StockItemID
INNER JOIN Purchasing.PurchaseOrders AS po_header
    ON po_line.PurchaseOrderID = po_header.PurchaseOrderID
WHERE po_line.IsOrderLineFinalized = 0
  AND po_header.IsOrderFinalized = 0
  AND po_line.OrderedOuters > po_line.ReceivedOuters;
