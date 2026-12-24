-- Creates reusable open purchase-line data for Power BI.
-- Uses the restored sample's current recorded status and received quantities.
-- User confirmed creation on 2026-10-19: line/key/order/product counts = 9/9/2/9.
USE WideWorldImporters;
GO

CREATE OR ALTER VIEW dbo.vw_OpenPurchaseLines
AS
SELECT
    po_line.PurchaseOrderLineID,
    po_line.PurchaseOrderID,
    po_line.StockItemID,
    po_header.SupplierID AS OrderSupplierID,
    supplier.SupplierName AS OrderSupplierName,
    item.StockItemName,
    po_header.OrderDate,
    po_header.ExpectedDeliveryDate,
    po_line.OrderedOuters,
    po_line.ReceivedOuters,
    po_line.OrderedOuters - po_line.ReceivedOuters AS OutstandingOuters,
    item.QuantityPerOuter,
    (po_line.OrderedOuters - po_line.ReceivedOuters)
        * item.QuantityPerOuter AS OutstandingUnits
FROM Purchasing.PurchaseOrderLines AS po_line
INNER JOIN Purchasing.PurchaseOrders AS po_header
    ON po_line.PurchaseOrderID = po_header.PurchaseOrderID
INNER JOIN Warehouse.StockItems AS item
    ON po_line.StockItemID = item.StockItemID
INNER JOIN Purchasing.Suppliers AS supplier
    ON po_header.SupplierID = supplier.SupplierID
WHERE po_header.IsOrderFinalized = 0
  AND po_line.IsOrderLineFinalized = 0
  AND po_line.OrderedOuters > po_line.ReceivedOuters;
GO

SELECT
    COUNT(*) AS OpenLineCount,
    COUNT(DISTINCT PurchaseOrderLineID) AS DistinctLineCount,
    COUNT(DISTINCT PurchaseOrderID) AS OpenPurchaseOrderCount,
    COUNT(DISTINCT StockItemID) AS ProductsWithOpenOrders
FROM dbo.vw_OpenPurchaseLines;
