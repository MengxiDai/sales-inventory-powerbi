# Sales, Inventory & Purchasing Analytics

An end-to-end **SQL Server, Power BI and Power Automate Desktop** portfolio project that turns sales transactions, inventory balances and open purchase orders into a four-page report and a local low-stock follow-up workflow.

[Download the Power BI report](WWI_Inventory_Analysis.pbix) · [View the four-page PDF](output/pdf/WWI_Portfolio_Report.pdf) · [Watch recorded demos](#recorded-demonstrations) · [Rebuild the project](docs/portfolio/SETUP.md)

## Project summary

The project follows an operational question from **stock exception to purchase follow-up**, while giving sales and customer users a consistent view of commercial performance. SQL views establish the row grain and business rules; Power BI adds measures, filters and navigation; a desktop flow turns an exported exception list into a follow-up CSV.

- **Challenge:** Stock balances, purchase packages, invoice headers and invoice lines describe different things. Joining them without controlling grain or units can duplicate revenue or misstate replenishment.
- **Approach:** Create separate inventory, purchase-order, purchase-line and invoice-line views; reconcile counts and monetary totals before building the report.
- **Solution:** Deliver Inventory, Purchasing, Sales and Customers pages with KPI cards, supplier/date filters, order details, rankings, drillthrough and reset controls.
- **Outcome:** The checked fictional sample contains **227 products, 2 low-stock products, 2 open purchase orders and 9 open lines**, alongside **172.26M revenue excluding tax across 70,510 invoices**. The local follow-up flow preserves the two stock exceptions and adds a consistent review instruction.

The source is Microsoft's **Wide World Importers** sample. These are portfolio results from fictional historical data, rather than measured savings or production business impact.

## Inventory overview

![Inventory overview dashboard](docs/evidence/screenshots/inventory.png)

The inventory page identifies products below their reorder level and places the shortage beside quantities already on order. A supplier slicer and product-count chart let the viewer narrow the product population without losing the operational context.

### Key results

| KPI | Result |
| --- | ---: |
| Total products | 227 |
| Low-stock products | 2 |
| Products with open purchase orders | 9 |
| Low-stock rate | 0.88% |
| Suppliers represented | 7 |

The exception table retains product ID, name, usual supplier, stock on hand, reorder level, target stock and outstanding purchase units. Its two rows are:

| Stock item | Stock on hand | Reorder level | Target stock | Outstanding units |
| --- | ---: | ---: | ---: | ---: |
| 86 — white XML-tag T-shirt, 5XL | 3 | 5 | 20 | 45,216 |
| 184 — brown shipping carton, 305 × 305 × 305 mm | 38 | 50 | 100 | 41,850 |

**Operational interpretation:** Both products are below reorder level and already have incoming purchase quantities. The next action is to review the existing orders and supplier delivery position before placing another order. Stock thresholds alone do not establish a new order quantity.

## Purchasing follow-up

![Purchasing follow-up dashboard](docs/evidence/screenshots/purchasing.png)

The purchasing page separates an **order summary** from the **individual outstanding purchase lines**. It supports investigating an inventory exception at product level and checking which order contains the remaining quantity.

| KPI | Result |
| --- | ---: |
| Open purchase orders | 2 |
| Open purchase lines | 9 |
| Distinct products on open orders | 9 |
| Overdue purchase orders | 0 |

Order **2073 / Fabrikam, Inc.** contains six open lines; order **2074 / Litware, Inc.** contains three. Both have an expected delivery date of **2016-06-20**, so neither is overdue against the exercise reference date **2016-05-31**.

Selecting an order filters its detail rows. Product drillthrough from Inventory carries the stock-item context into Purchasing; reset controls restore the default view. Purchase counts are defined from the filtered detail population so a product selection can affect the cards consistently.

## Sales overview

![Sales overview dashboard](docs/evidence/screenshots/sales.png)

The sales page combines revenue, invoice count, source line profit and margin with a monthly trend and the top eight products by revenue. The invoice-date slicer supports inspecting a chosen portion of the sales history.

| KPI | Checked baseline |
| --- | ---: |
| Revenue excluding tax | 172,261,341.20 |
| Invoices | 70,510 |
| Invoice lines | 228,265 |
| Source line profit | 85,729,180.90 |
| Line-profit margin | 49.77% |
| Recorded sales period | 2013-01-01 to 2016-05-31 |

The report rounds some cards to millions or thousands; the table above gives the reconciled source totals. **Air cushion machine (Blue)** is the highest-revenue product in the displayed ranking, at approximately **11.1M**.

A currency code has not been independently established, so amounts are presented without an invented currency symbol. **2016 contains January–May only**; it is not a full-year comparison. Source line profit is not company net profit.

## Customer performance

![Customer performance dashboard](docs/evidence/screenshots/customers.png)

The customer page combines a ranked customer table with the top eight customers by revenue. The detail table brings revenue, line profit, invoices and margin together, while the date slicer and chart selection support a closer review of the selected population.

The customer lookup contains **663 rows**, as recorded in the model-build validation. **Tailspin Toys (Inguadona, MN)** leads the displayed revenue ranking at **381,585.35**, with **126 invoices**. This is a sample observation, rather than a claim about a real customer's commercial value.

Margin is recalculated as total line profit divided by total revenue in the current filter context. It is not an average of the percentages displayed for individual customers.

## Recorded demonstrations

The animated previews below play directly in the README. Click them or use the MP4 links for a larger view. The clips come from the supplied Windows screen recordings; audio is removed.

### Report page navigation

[![Recorded navigation between report pages](docs/evidence/videos/report-page-navigation.gif)](docs/evidence/videos/report-page-navigation.mp4)

[Watch navigation MP4](docs/evidence/videos/report-page-navigation.mp4) · [Customer-page close look](docs/evidence/videos/customer-performance-preview.mp4)

The navigation recording shows the page buttons switching between Inventory, Purchasing, Sales and Customers, including the original report-loading transitions.

### Exporting a low-stock exception list

[Watch the CSV export recording](docs/evidence/videos/low-stock-csv-export.mp4)

This clip shows the inventory visual's export command, CSV save dialog and return to the report. The resulting [input example](data/powerbi_low_stock_export.csv) contains the two low-stock products.

### Running the desktop follow-up flow

[![Recorded low-stock follow-up flow and completion message](docs/evidence/videos/low-stock-follow-up.gif)](docs/evidence/videos/low-stock-follow-up.mp4)

[Watch desktop flow MP4](docs/evidence/videos/low-stock-follow-up.mp4) · [Inspect the output CSV](data/low_stock_follow_up_example.csv)

The run shows Power Automate Desktop and its completion message for **two low-stock items**. The output preserves the original columns and adds `FollowUpAction`.

**Video coverage:** Navigation, CSV export and desktop-flow completion are shown in the available recordings. Drillthrough, date-filter and reset tests were documented during development; the supplied recordings do not capture those complete sequences. [Evidence index and recording timestamps](docs/portfolio/EVIDENCE.md) · [Interactive review checklist](docs/portfolio/VALIDATION.md).

## Business questions

1. Which products are below their reorder level?
2. Are replenishment orders already open for those products?
3. Which suppliers, orders and purchase lines need follow-up?
4. How do revenue and line profit change across the recorded months?
5. Which products and customers contribute the most revenue?
6. How can an exported exception list become a consistent local follow-up file?

## Selected findings

- **Low stock does not automatically mean a new purchase order is needed.** Both exceptions already have open incoming quantities, so the follow-up action starts with existing orders.
- **Fabrikam and Litware account for 141 of 227 products**, approximately **62.1%** of the product catalogue. This is product-count concentration, not purchase-spend concentration.
- **The open-order population is small but traceable:** two orders expand into nine uniquely identified lines, with six belonging to Fabrikam and three to Litware.
- **No order is overdue at the exercise reference date.** Their expected dates fall after 2016-05-31; comparing the historical sample to today's date would answer a different question.
- **The leading sales product generates about 11.1M**, making product-level ranking a useful entry point into revenue composition.
- **Sales and customer totals reconcile to the same invoice-line baseline.** Distinct invoice counts and ratio-based margins keep the meaning of totals consistent.
- **The final year is incomplete.** The report keeps the January 2013–May 2016 coverage visible so viewers can interpret the monthly chart correctly.

## Data model

The model keeps sales and purchasing at their own grain rather than joining both detail tables into one wide fact table.

| Power BI table | Row grain | Main key / relationship |
| --- | --- | --- |
| `InventoryOverview` | One stock item with its balance and aggregated incoming units | `StockItemID`; filters purchase lines |
| `OpenPurchaseOrders` | One eligible open purchase order | `PurchaseOrderID`; filters purchase lines |
| `OpenPurchaseLines` | One eligible open purchase-order line | `PurchaseOrderLineID` |
| `vw_SalesLines` | One invoice line, with invoice date and customer | `InvoiceLineID` |
| `vw_SalesCustomers` | One customer lookup row | `CustomerID`; filters sales lines |
| `vw_SalesProducts` | One product lookup row | `StockItemID`; filters sales lines |

```mermaid
flowchart LR
    I["InventoryOverview · one stock item"] -->|"StockItemID · 1 to many"| P["OpenPurchaseLines · one order line"]
    O["OpenPurchaseOrders · one order"] -->|"PurchaseOrderID · 1 to many"| P
    C["vw_SalesCustomers · one customer"] -->|"CustomerID · 1 to many"| S["vw_SalesLines · one invoice line"]
    G["vw_SalesProducts · one product"] -->|"StockItemID · 1 to many"| S
```

The arrows describe single-direction filtering into the detail tables. Product drillthrough transfers report filter context between pages. The saved sales pages use the native invoice-date slicer/hierarchy; a separate calendar dimension is not part of this version.

## Data preparation with SQL

The analytical layer is built from the restored SQL Server database:

1. **Explore source tables and keys.** Distinguish invoices from invoice lines, orders from order lines, and product identifiers from stock quantities.
2. **Define eligible purchase lines.** Keep lines where both the order and line are unfinished and ordered outer packages exceed received outer packages.
3. **Convert packages to units.** Calculate `(OrderedOuters - ReceivedOuters) × QuantityPerOuter` before comparing incoming quantities with stock on hand.
4. **Aggregate before joining inventory.** Group incoming quantities by stock item, then left-join the result to inventory so products without open orders remain present with zero incoming units.
5. **Preserve invoice-line grain.** Bring invoice dates, customer IDs and document type from the header into each sales line; retain source monetary signs and line IDs.
6. **Reconcile before visualization.** Check duplicate keys, missing headers/prices, customer/product coverage and the relationship between net, tax and gross amounts.

| Script | Purpose |
| --- | --- |
| [19 — Inventory view](sql/19_inventory_view_fixed_standalone.sql) | Stock, supplier and incoming-unit overview |
| [23 — Open purchase lines](sql/23_create_open_purchase_lines_view.sql) | Eligible order lines with package-to-unit conversion |
| [24 — Open purchase orders](sql/24_create_open_purchase_orders_view.sql) | One row per open order |
| [31 — Sales checks](sql/31_sales_baseline_checks.sql) | Counts, date range and monetary reconciliation |
| [32 — Sales model views](sql/32_create_sales_model_views.sql) | Invoice-line fact and customer/product lookups |

## Power BI and DAX techniques demonstrated

- Import SQL views through Power Query and validate data types.
- Set active, single-direction one-to-many relationships.
- Use distinct counts for products, invoices and purchase orders.
- Calculate low-stock counts and rates in the current filter context.
- Calculate revenue from stored gross amounts less tax and retain source line profit.
- Recalculate margin as a ratio of totals rather than summing percentages.
- Keep product-specific purchase counts tied to purchase-detail context.
- Build supplier/date slicers, Top-N rankings and linked summary/detail tables.
- Add stock-item drillthrough, return navigation and reset bookmarks.
- Use consistent dark report styling, clear page navigation and visible historical-date notes.

[Metric definitions and calculation rules](docs/portfolio/METRICS.md) explain the denominators, purchase eligibility and overdue-date convention.

## Power Automate Desktop workflow

The operational path is:

```text
Power BI low-stock table
    → manual CSV export
    → read CSV in Power Automate Desktop
    → add FollowUpAction to every row
    → write follow-up CSV
    → display record count and output location
```

The two-row output adds **“Review open purchase orders and supplier before reordering”** while preserving product IDs, stock thresholds and outstanding quantities.

![Power Automate Desktop flow and two-record completion message](docs/evidence/power-automate-low-stock-run-2026-12-23.png)

A second local flow creates a timestamped snapshot containing the saved PBIX and README. Both flows are **manually triggered and machine-specific**. The repository provides [rebuild instructions](docs/portfolio/AUTOMATION.md) and CSV examples; it does not contain an importable PAD solution.

## Validation

![SQL sales baseline and reconciliation checks](docs/evidence/sales-baseline-checks.png)

| Check | Result |
| --- | ---: |
| Invoice lines / distinct invoice-line IDs | 228,265 / 228,265 |
| Missing invoice headers / unit prices | 0 / 0 |
| Net-plus-tax / tax-calculation mismatches | 0 / 0 |
| Revenue excluding tax + tax | 172,261,341.20 + 25,782,098.25 |
| Revenue including tax | 198,043,439.45 |
| Credit notes in the checked sample | 0 |
| Inventory rows / distinct stock items | 227 / 227 |
| Open-line packaging mismatches / invalid conversion factors | 0 / 0 |
| Low-stock CSV output | 2 rows, original values retained, action populated |

SQL results, saved-page checks, development interaction checks and recording coverage are distinguished in [VALIDATION.md](docs/portfolio/VALIDATION.md). Current packaging checks confirm file integrity and media decoding; they do not constitute a fresh rerun of every database query.

## Repository structure

```text
sales-inventory-powerbi/
├── README.md
├── WWI_Inventory_Analysis.pbix
├── sql/                         # Five canonical view/check scripts
├── data/                        # Low-stock input and follow-up output examples
├── docs/
│   ├── evidence/
│   │   ├── screenshots/         # Four final report pages
│   │   └── videos/              # Recorded MP4 demos and animated previews
│   └── portfolio/               # Setup, metrics, automation and validation
├── output/pdf/
│   └── WWI_Portfolio_Report.pdf
└── sources/
    └── Microsoft-samples-LICENSE.txt
```

Raw database backups, full desktop recordings, local tools and machine-specific working files are excluded from the public package.

## Data source and license

**Microsoft Wide World Importers** is a fictional wholesale-business sample covering sales, purchasing, warehouse and related operational records.

- [Official sample release and database backup](https://github.com/microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0)
- [Microsoft SQL Server samples repository](https://github.com/microsoft/sql-server-samples)
- [Included Microsoft sample license](sources/Microsoft-samples-LICENSE.txt)

The sample's license governs its data and adapted sample material. No separate blanket license is asserted over all portfolio artifacts.

## How to view the report

1. **Browser review:** Browse the four page images, animated previews and MP4 recordings above. The [PDF](output/pdf/WWI_Portfolio_Report.pdf) provides all four static pages.
2. **Interactive review:** Download the [PBIX](WWI_Inventory_Analysis.pbix) and open it in Power BI Desktop. Use slicers and table/chart selections; in Desktop edit mode, buttons require **Ctrl+click**.
3. **Refresh or rebuild:** Restore the official WWI database, run the SQL view scripts, and update the report's SQL Server source and credentials. Follow [SETUP.md](docs/portfolio/SETUP.md).
4. **Recreate the desktop flow:** Use the CSV examples and [AUTOMATION.md](docs/portfolio/AUTOMATION.md), replacing local file paths for your machine.

### Scope and next steps

This version demonstrates a local historical-sample report and manual desktop workflow. SharePoint follow-up lists, cloud notifications, scheduled refresh and Power BI service deployment remain future extensions. Inventory balances are not a reconstructed stock-history series; current lookup names are used for customers and products. The zero-credit-note sample does not test nonzero return scenarios.
