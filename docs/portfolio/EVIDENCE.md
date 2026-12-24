# Evidence and demonstrations

This index separates what is visible in the report, what the supplied recordings show, and what was checked during development.

## Final report pages

| Page | Image | What to inspect |
| --- | --- | --- |
| Inventory | [Full page](../evidence/screenshots/inventory.png) | 227 products, two exceptions, incoming units and supplier distribution |
| Purchasing | [Full page](../evidence/screenshots/purchasing.png) | 2 orders, 9 lines/products, zero overdue and order/line detail |
| Sales | [Full page](../evidence/screenshots/sales.png) | Revenue, invoices, line profit, monthly trend and top products |
| Customers | [Full page](../evidence/screenshots/customers.png) | Customer ranking, revenue, invoices and recalculated margins |

[Four-page PDF](../../output/pdf/WWI_Portfolio_Report.pdf). The images come from actual Power BI Desktop window captures assembled into a PDF and rendered to PNG. Chart values are not repainted. The static pages show the visible portion of scrollable tables; use the PBIX for the remaining rows/columns.

## Recorded demonstrations

The README embeds two GIF previews. All four MP4 clips are linked there and below.

| Recording | Source interval | Length | What it shows |
| --- | --- | ---: | --- |
| [Report page navigation](../evidence/videos/report-page-navigation.mp4) | Short original, 00:00–00:10 | 10 s | Page-button navigation through Inventory, Purchasing, Sales and Customers; original loading transitions retained |
| [Low-stock CSV export](../evidence/videos/low-stock-csv-export.mp4) | Long original, 00:06–00:12 | 6 s | Inventory visual export command, CSV save dialog, overwrite confirmation and return to the report |
| [Desktop follow-up flow](../evidence/videos/low-stock-follow-up.mp4) | Long original, 00:20–00:31 | 11 s | PAD execution/completion message for two low-stock records |
| [Customer page close look](../evidence/videos/customer-performance-preview.mp4) | Short original, 00:06–00:18 | 12 s | Stable customer-page appearance and baseline KPIs |

- [Navigation GIF](../evidence/videos/report-page-navigation.gif): short original 00:00–00:08.
- [Follow-up GIF](../evidence/videos/low-stock-follow-up.gif): long original 00:20–00:29.

The GIFs and MP4s are silent derivatives of the preserved user recordings. They retain source timing, apart from resampling frames for file size. GIFs are lower-resolution previews; MP4s are available for a closer view. Complete originals are preserved locally and excluded from the public package because the long session also includes unrelated desktop/file-browsing activity.

## Interaction coverage

| Behavior | Evidence available |
| --- | --- |
| Page navigation | Recording above |
| Low-stock CSV export | Recording above and input CSV |
| PAD follow-up completion | Recording, screenshot and inspected output CSV |
| Stock-item drillthrough / purchasing reset | Development handoff records item 184 → order 2074, then reset to 2 orders / 9 lines; not a complete recorded sequence |
| Purchase-order selection | Development/user checks record 2073 → 6 lines, 2074 → 3 lines, clear → 9; not a complete recorded sequence |
| Invoice-date filter / sales reset | Development handoff records 172.26M → 71.97M → 172.26M; not a complete recorded sequence |
| Customer selection / reset | Development check recorded; stable customer preview does not demonstrate the full interaction |
| Local snapshot flow | Previous development test recorded; not demonstrated by the low-stock clip |

For a hands-on review, follow the checks in [VALIDATION.md](VALIDATION.md). The available videos establish their visible sequences; they are not labelled as recordings of the unrecorded checks.

## Data and automation checks

- [Sales SQL baseline and reconciliation](../evidence/sales-baseline-checks.png).
- [Inventory SQL validation](../evidence/inventory-validation-2026-10-18.png).
- [PAD two-record completion screenshot](../evidence/power-automate-low-stock-run-2026-12-23.png).
- [Low-stock input CSV](../../data/powerbi_low_stock_export.csv) and [follow-up output CSV](../../data/low_stock_follow_up_example.csv).
- [Package audit](release-audit.json): file hashes, saved report page names, media provenance and decoding checks.

The audit is a timestamped pre-upload packaging check. Its publication flag refers to that revision's packaging stage; the live repository and its latest commit establish the published state.

All visible business records belong to Microsoft's fictional historical sample.
