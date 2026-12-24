# Setup and review

## Fast review

Open `output/pdf/WWI_Portfolio_Report.pdf` or `docs/evidence/screenshots/`. Open `WWI_Inventory_Analysis.pbix` in Power BI Desktop for the imported report. Buttons in Desktop edit mode use Ctrl+click. The PDF is static and shows visible table rows; use the PBIX to scroll tables and interact with filters.

## Rebuild the SQL views

1. Install a compatible SQL Server instance and SSMS. Development used SQL Server 2025 Developer.
2. Download and restore `WideWorldImporters-Full.bak` from the [official WWI release](https://github.com/microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0), naming the database `WideWorldImporters`.
3. In SSMS, run each complete file in this order:

| Order | Script |
| --- | --- |
| 1 | [Inventory view](../../sql/19_inventory_view_fixed_standalone.sql) |
| 2 | [Open purchase lines](../../sql/23_create_open_purchase_lines_view.sql) |
| 3 | [Open purchase orders](../../sql/24_create_open_purchase_orders_view.sql) |
| 4 | [Sales model views](../../sql/32_create_sales_model_views.sql) |
| Check | [Sales baseline checks](../../sql/31_sales_baseline_checks.sql) |

Use whole files: `GO` separates the database context, view creation and validation batches. Each view script uses `CREATE OR ALTER VIEW`.

## Power BI refresh

Open the PBIX, update the SQL Server source to your instance and the restored database, authenticate with an account permitted to read the views, and refresh. The original source was `localhost` with Windows authentication. Keep encrypted connections and use a valid trusted server certificate where required by the environment.

The saved report uses `InventoryOverview`, `OpenPurchaseOrders`, `OpenPurchaseLines`, `vw_SalesLines`, `vw_SalesCustomers` and `vw_SalesProducts`. CustomerID and StockItemID identify sales dimensions; InvoiceLineID identifies each sales detail. InvoiceDate drives sales date filtering. Do not join sales and purchase detail directly by product to calculate revenue.

## Local automation

The original desktop flows are not packaged as an importable solution. Rebuild them from [AUTOMATION.md](AUTOMATION.md), changing all source and destination paths for your machine. Input and output examples are in `data/`.

## Data scope

The imported sample covers January 2013 through May 2016. It is not current operational data. Inventory holdings are balances from the restored sample, not a reconstructed historical inventory series. Current customer/product lookup names are used for display.
