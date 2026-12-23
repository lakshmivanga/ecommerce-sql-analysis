# E-Commerce SQL Analysis

Relational SQL Server (SSMS) project modeling an Amazon-style e-commerce database across customers, products, orders, order_items, and payments.

## Project Structure
- sql/01_schema.sql - Database and table definitions with primary/foreign keys
- sql/02_seed.sql - Sample seed data including delivered, pending, and cancelled orders
- sql/03_analysis.sql - Revenue by order status and net paid revenue per customer

## Key Queries
- Gross revenue and order count grouped by order_status
- Collected payment totals per customer filtered to Paid status
