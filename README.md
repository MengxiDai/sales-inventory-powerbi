# Wide World Importers | Sales, Inventory & Purchasing BI

**SQL Server · Power BI · DAX · Power Automate Desktop**

A four-page BI portfolio project that connects low-stock exceptions with open purchase orders, explores sales and customer performance, and produces a local follow-up CSV. Built with Microsoft's fictional Wide World Importers sample data.

![Sales overview](docs/evidence/screenshots/sales.png)

**Explore:** [Four-page PDF](output/pdf/WWI_Portfolio_Report.pdf) · [Power BI report](WWI_Inventory_Analysis.pbix) · [Evidence & demos](docs/portfolio/EVIDENCE.md)

## Business questions

- Which products are below their reorder level, and are replenishment orders already open?
- Which purchase orders and items need follow-up?
- How do revenue and source line profit vary by month, product and customer?
- How can a manually exported exception list become a consistent local follow-up file?

## Report pages

| Page | Main features |
| --- | --- |
| Inventory | Stock KPIs, low-stock items, supplier slicer and supplier distribution |
| Purchasing | Open-order KPIs, order summary, item details, stock-item drillthrough and reset |
| Sales | Revenue, invoices, line profit, margin, monthly trends, top products and invoice-date slicer |
| Customers | Customer ranking, top customers, cross-filtering, date slicer and reset |

## Verified sample baseline

| Metric | Value |
| --- | ---: |
| Sales period | 2013-01-01 to 2016-05-31 |
| Invoices / invoice lines | 70,510 / 228,265 |
| Revenue excluding tax | 172,261,341.20 |
| Source line profit | 85,729,180.90 |
| Line-profit margin | 49.77% |
| Products / low-stock products | 227 / 2 |
| Open purchase orders / lines | 2 / 9 |

Currency has not been independently identified, so no currency symbol is assigned. **2016 is a partial year.** Purchase delivery status uses the exercise reference date **2016-05-31**. Source line profit is not company net profit.

## Implementation

1. Explored business tables and checked row grain, keys, date coverage and monetary reconciliation.
2. Created SQL views at inventory-item, purchase-order, purchase-line and invoice-line grain. Converted remaining purchase packages to units before comparing with inventory.
3. Built Power BI relationships, DAX measures, filters, drillthrough and reset bookmarks; kept sales and purchasing facts at their own grain.
4. Built two manually triggered Power Automate Desktop flows: a PBIX/README snapshot and a low-stock CSV follow-up file.

The local follow-up demo shows the flow completion message for two low-stock records. The included customer clip is a page preview; it does not demonstrate drillthrough or filtering. See [evidence coverage](docs/portfolio/EVIDENCE.md) for the distinction.

## Run or review

- **Quick review:** open the PDF or the page images; SQL Server is not needed for these previews.
- **Interactive review:** open the PBIX in Power BI Desktop. Use **Ctrl+click** for report buttons in Desktop edit mode.
- **Refresh/rebuild:** restore the official WWI sample, run the canonical SQL scripts, then update the report's SQL Server connection. Follow [setup](docs/portfolio/SETUP.md).
- **Local automation:** use the included input/output examples and [flow rebuild guide](docs/portfolio/AUTOMATION.md). PAD flows are saved locally on the original machine; an importable flow solution is not included.

## Scope and evidence

This is a local historical-sample portfolio demonstration. The CSV export and desktop flows are manual. SharePoint integration, cloud notifications, scheduled refresh and a published Power BI service deployment are future extensions.

Validation includes unique invoice-line IDs, missing header/price checks, amount/tax reconciliation, lookup coverage, saved PBIX pages and reviewed report exports. [Validation & limitations](docs/portfolio/VALIDATION.md) · [Metric definitions](docs/portfolio/METRICS.md).

Data and adapted sample code come from [Microsoft's WWI sample](https://github.com/microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0). The Microsoft sample license is included in [sources](sources/Microsoft-samples-LICENSE.txt). These figures do not describe a real business or measured business impact.
