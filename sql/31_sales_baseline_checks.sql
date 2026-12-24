-- Sales baseline: execute the complete script and review four result sets together.
-- Read-only. Four result sets confirmed by user screenshot; see docs/09-sales-data-exploration.md.
USE WideWorldImporters;
GO

-- 1. Invoice 2: verify net line amounts, stored tax and gross line amounts.
SELECT
    InvoiceLineID,
    InvoiceID,
    Quantity,
    UnitPrice,
    ROUND(Quantity * UnitPrice, 2) AS AmountExcludingTax,
    TaxAmount,
    ExtendedPrice AS AmountIncludingTax
FROM Sales.InvoiceLines
WHERE InvoiceID = 2
ORDER BY InvoiceLineID;

-- 2. Header population and date coverage.
SELECT
    DB_NAME() AS CurrentDatabase,
    COUNT(*) AS InvoiceCount,
    MIN(InvoiceDate) AS FirstInvoiceDate,
    MAX(InvoiceDate) AS LastInvoiceDate,
    COALESCE(SUM(CASE WHEN IsCreditNote = 1 THEN 1 ELSE 0 END), 0)
        AS CreditNoteCount
FROM Sales.Invoices;

-- 3. Separate ordinary invoices and credit notes before defining sales metrics.
-- InvoiceCountWithLines counts headers represented in the detail population.
-- Keep stored signs; do not exclude or negate credit-note records at this stage.
SELECT
    invoice_header.IsCreditNote,
    COUNT(DISTINCT invoice_header.InvoiceID) AS InvoiceCountWithLines,
    COUNT(*) AS InvoiceLineCount,
    SUM(invoice_line.ExtendedPrice - invoice_line.TaxAmount)
        AS AmountExcludingTax,
    SUM(invoice_line.TaxAmount) AS TaxAmount,
    SUM(invoice_line.ExtendedPrice) AS AmountIncludingTax,
    SUM(invoice_line.LineProfit) AS LineProfit
FROM Sales.InvoiceLines AS invoice_line
LEFT JOIN Sales.Invoices AS invoice_header
    ON invoice_line.InvoiceID = invoice_header.InvoiceID
GROUP BY invoice_header.IsCreditNote
ORDER BY invoice_header.IsCreditNote;

-- 4. Grain, missing headers/prices and stored amount reconciliation.
-- Decimal fields permit exact comparison of the rounded monetary values.
SELECT
    COUNT(*) AS InvoiceLineCount,
    COUNT(DISTINCT invoice_line.InvoiceLineID) AS DistinctLineCount,
    COALESCE(SUM(CASE WHEN invoice_header.InvoiceID IS NULL
        THEN 1 ELSE 0 END), 0) AS MissingInvoiceCount,
    COALESCE(SUM(CASE WHEN invoice_line.UnitPrice IS NULL
        THEN 1 ELSE 0 END), 0) AS MissingUnitPriceCount,
    COALESCE(SUM(CASE
        WHEN invoice_line.UnitPrice IS NOT NULL
         AND ROUND(invoice_line.Quantity * invoice_line.UnitPrice, 2)
             + invoice_line.TaxAmount <> invoice_line.ExtendedPrice
        THEN 1 ELSE 0 END), 0) AS LineAmountMismatchCount,
    COALESCE(SUM(CASE
        WHEN invoice_line.UnitPrice IS NOT NULL
         AND ROUND(invoice_line.Quantity * invoice_line.UnitPrice
             * invoice_line.TaxRate / 100.0, 2) <> invoice_line.TaxAmount
        THEN 1 ELSE 0 END), 0) AS TaxAmountMismatchCount
FROM Sales.InvoiceLines AS invoice_line
LEFT JOIN Sales.Invoices AS invoice_header
    ON invoice_line.InvoiceID = invoice_header.InvoiceID;
