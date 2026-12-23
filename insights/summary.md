# Insights Summary

Key takeaways generated from EcommerceDB in SSMS using sql/03_analysis.sql.

## Exported Files
- category_revenue.csv - Delivered units sold and revenue by product category
- payment_reconciliation.csv - Order item totals compared against payment amounts and variances
- customer_spend_rank.csv - All customers ranked by collected Paid spend using DENSE_RANK()

## What to Check First
- Confirm variance is 0.00 on Delivered orders and matches Refunded/Pending expectations on non-delivered rows
- Compare gross order totals against net Paid totals so cancelled or pending carts are never double-counted
