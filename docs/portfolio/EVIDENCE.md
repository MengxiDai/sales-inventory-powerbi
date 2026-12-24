# Evidence and demonstrations

## Final report previews

The four images are rendered from a PDF assembled from actual Power BI Desktop window captures. PDF page clipping retains the report canvas and excludes application chrome; chart values and report content are not repainted or generated. The native PDF export was also inspected, but its printed application header overlapped date-slicer captions, so direct report captures are used for the published preview.

| Page | Preview |
| --- | --- |
| Inventory | [Image](../evidence/screenshots/inventory.png) |
| Purchasing | [Image](../evidence/screenshots/purchasing.png) |
| Sales | [Image](../evidence/screenshots/sales.png) |
| Customers | [Image](../evidence/screenshots/customers.png) |

[Four-page PDF](../../output/pdf/WWI_Portfolio_Report.pdf). Tables are scrollable in the PBIX; a static image/PDF shows only the visible rows and columns.

## Curated video clips

| Clip | Duration | What it supports |
| --- | ---: | --- |
| [Low-stock desktop flow](../evidence/videos/low-stock-follow-up.mp4) | 11 seconds | PAD flow execution/completion message for two records |
| [Customer page preview](../evidence/videos/customer-performance-preview.mp4) | 12 seconds | Customer page appearance and baseline KPIs |

Clips are silent H.264 MP4 derivatives of the supplied Windows screen recordings. The complete originals were preserved locally before editing and are excluded from the publication package. The long original includes file browsing and drafting; those sections are omitted. The short original contains navigation/loading transitions; the published customer preview uses its stable customer-page interval.

These clips **do not show** the stock-item drillthrough, date-slicer test or reset sequence. Those behaviors are recorded in the development handoff, not presented as newly video-verified. The final page export does confirm unfiltered baseline KPIs. For an interactive review, use the PBIX and the acceptance steps in [VALIDATION.md](VALIDATION.md).

## Data and automation checks

- [Sales SQL baseline](../evidence/sales-baseline-checks.png)
- [Inventory SQL validation](../evidence/inventory-validation-2026-10-18.png)
- [PAD completion screenshot](../evidence/power-automate-low-stock-run-2026-12-23.png)
- [Low-stock input](../../data/powerbi_low_stock_export.csv) and [inspected output](../../data/low_stock_follow_up_example.csv)
- [Package audit](release-audit.json): file hashes, saved page names, media checks and release scope.

The audit is a timestamped packaging record created before uploading; its publication flag describes that point in time, not the live repository's publication status.

All customer, supplier and product data shown belongs to Microsoft's fictional sample business.
