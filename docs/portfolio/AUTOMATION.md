# Local desktop automation

Two Power Automate Desktop flows were created and manually demonstrated on the development machine. They are local flows, not cloud-triggered integrations. This repository includes rebuild instructions and sample CSVs, rather than an exported/importable PAD solution.

## Low-stock follow-up

**Flow name:** `WWI - Low Stock Follow-up`

1. In Power BI, export the low-stock table as CSV to `data/powerbi_low_stock_export.csv`. Retain these columns: StockItemID, StockItemName, UsualSupplierName, QuantityOnHand, ReorderLevel, TargetStockLevel, OutstandingUnits.
2. In PAD, use **Read from CSV file** with the first line as column names, producing a data table.
3. Add a text column named **FollowUpAction** to that data table.
4. Loop over the data rows. Set FollowUpAction to `Review open purchase orders and supplier before reordering`.
5. Write the data table to a CSV in your Documents folder, including column names. The original output was `WWI_LowStock_FollowUp.csv`.
6. Display a completion message containing the row count and output path.

The captured run reports two low-stock records. The inspected output has the two original stock items (86 and 184), retains their stock and outstanding-unit values, and adds the action text. Compare [input](../../data/powerbi_low_stock_export.csv) and [output example](../../data/low_stock_follow_up_example.csv).

This flow adds a review instruction; it does not contact suppliers, create purchase orders, independently decide reorder quantities or refresh Power BI. Update the exported input before running it with changed data.

## Project snapshot

**Flow name:** `WWI - Local Project Snapshot`

1. Save the PBIX and README.
2. Get the current local date/time and format it as `yyyyMMdd_HHmmss`.
3. Create a folder named `WWI_Snapshot_<timestamp>` under Documents.
4. Copy `WWI_Inventory_Analysis.pbix` and `README.md` into it.

This is a two-file, manually triggered snapshot. It does not copy the entire repository, refresh data, publish to the service or schedule a run. Its previous test is documented in the project handoff; it was not rerun during portfolio packaging.

## Portability

Replace absolute paths when recreating the flows on another machine. Keep the input CSV structure unchanged. SharePoint lists, cloud notifications and organization-level credentials have not been configured or validated for this project.
