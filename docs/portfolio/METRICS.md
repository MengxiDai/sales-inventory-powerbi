# Metric definitions

| Metric | Definition |
| --- | --- |
| Revenue excluding tax | Sum of `SalesLines.AmountExcludingTax`, sourced as `ExtendedPrice - TaxAmount` |
| Revenue including tax | Sum of stored `ExtendedPrice` |
| Tax | Sum of stored `TaxAmount` |
| Invoices | Distinct count of InvoiceID in the current sales-detail filter context |
| Line profit | Sum of source `LineProfit`; not enterprise net profit |
| Profit margin | Line profit divided by revenue excluding tax; ratio recalculated at totals |
| Low-stock products | Products with QuantityOnHand strictly less than ReorderLevel |
| Low-stock rate | Low-stock product count divided by total product count |
| Outstanding purchase units | Sum of `(OrderedOuters - ReceivedOuters) * QuantityPerOuter` for eligible open lines |
| Open purchase orders | Distinct PurchaseOrderID in the eligible purchase-detail context |
| Open purchase products | Distinct StockItemID in the eligible purchase-detail context; not the sum of per-order distinct counts |
| Overdue purchase orders | Open orders with a nonblank ExpectedDeliveryDate before the exercise reference date, 2016-05-31 |

Purchase eligibility requires both the header and line to be unfinished and ordered packages to exceed received packages. The sample's two low-stock items already have substantial incoming quantities; the local follow-up action is to review open purchase orders and supplier status before reordering.

The [official invoice creation procedure](https://github.com/microsoft/sql-server-samples/blob/master/samples/databases/wide-world-importers/wwi-ssdt/wwi-ssdt/Website/Stored%20Procedures/InvoiceCustomerOrders.sql) calculates gross line price as rounded quantity times unit price plus rounded tax. It derives line profit using the item cost available at invoice creation. `LineProfit` is a source-system measure and does not establish company-wide net profit.

The checked dataset contains zero credit notes. Views retain IsCreditNote and stored monetary signs, but a nonzero credit-note branch has not been empirically tested. No additional currency symbol, exchange-rate conversion or refund adjustment is applied.
