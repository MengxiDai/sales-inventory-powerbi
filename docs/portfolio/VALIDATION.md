# Validation and acceptance

## Confirmed baseline

| Check | Result | Evidence |
| --- | --- | --- |
| Invoice count | 70,510 | SQL result screenshot |
| Invoice lines / distinct line IDs | 228,265 / 228,265 | SQL result screenshot |
| Revenue excluding tax | 172,261,341.20 | SQL screenshot and final Customers report total |
| Tax / revenue including tax | 25,782,098.25 / 198,043,439.45 | SQL result screenshot |
| Line profit | 85,729,180.90 | SQL screenshot and final Customers report total |
| Missing invoice / unit price | 0 / 0 | SQL result screenshot |
| Net-plus-tax / tax-formula mismatches | 0 / 0 | SQL result screenshot |
| Credit-note count | 0 | SQL result screenshot |
| Product count / low stock | 227 / 2 | SQL evidence and final Inventory export |
| Open orders / lines / products / overdue | 2 / 9 / 9 / 0 | Final Purchasing export |
| Saved report pages | Inventory, Purchasing, Sales, Customers | PBIX ZIP report-definition inspection |
| Follow-up output | Two rows; FollowUpAction populated; source values retained | Inspected output CSV and original run clip |

The handoff additionally records 663 customers, 227 products and zero missing lookup keys after running script 32. The packaging pass does not establish a fresh SQL Server connection or rerun database queries. Source SQL has an offline syntax check; this is separate from runtime data evidence.

## Interactive acceptance checks

The development handoff reports these checks passed. They have not all been rerun or newly screen-recorded during packaging:

1. Inventory: select Fabrikam; expect 74 products, one low-stock item and 1.35% low-stock rate. Clear the selection.
2. Inventory to Purchasing: right-click low-stock item 184 and drill through; expect order 2074 with one matching line/product. Reset purchasing filters; expect 2 orders and 9 lines/products.
3. Purchasing: select order 2073, then 2074; expect 6, then 3 detail rows. Clear; expect 9 rows.
4. Sales: apply an invoice-date range and confirm KPIs/charts change. Reset and expect revenue 172.26M, invoices 71K (rounded), line profit 85.73M and margin 49.77%.
5. Customers: select a customer and check the related visuals; clear/reset to restore baseline totals.

## Limits

- Data is historical, fictional and covers a partial 2016; no full-year 2016 comparison is implied.
- A currency code has not been verified. Numeric formatting does not establish a currency.
- Inventory balances do not reconstruct historical stock levels. Purchase status uses the exercise reference date 2016-05-31.
- Customer/product names use current lookup records rather than an as-of-name-history reconstruction.
- The zero-credit-note sample does not test return/credit behavior on nonzero examples.
- Desktop automation is manual and machine-specific. No importable PAD solution, SharePoint/cloud workflow, scheduled refresh or service deployment is included.
- A static report preview does not contain every scrollable table row. Open the PBIX for the full interaction.
