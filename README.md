# ?? Supply Chain Analytics | Snowflake • dbt • Power BI

## ?? Project Overview

This project demonstrates an end-to-end Supply Chain Analytics solution built using **Snowflake**, **dbt**, and **Power BI**.

The project starts with raw transactional data from the **Wide World Importers** dataset, transforms it into a clean dimensional Data Warehouse using dbt, and delivers interactive dashboards in Power BI to support business decision-making.

---

# ?? Project Architecture

![Architecture](screenshots/architecture.png)

The project follows a modern analytics engineering workflow:

```
Source Data
      ?
      ?
Snowflake
(Raw Layer)
      ?
      ?
dbt Staging Models
      ?
      ?
Dimensions & Fact Tables
(Data Warehouse)
      ?
      ?
Power BI
Interactive Dashboards
```

---

# ??? Data Warehouse Design

The data warehouse was designed using a **Galaxy Schema.

The warehouse consists of three fact tables that share multiple conformed dimensions, enabling cross-functional analysis across sales, invoices, and inventory transactions.

### Fact Tables

- Fact Sales
- Fact Inventory Transactions
- Fact Invoices

### Dimension Tables

- Dim Customers
- Dim Suppliers
- Dim People
- Dim Stock Items
- Dim Stock Groups
- Dim Location
- Dim Date
- Dim Time
- Dim Transaction Types
- Dim Delivery Method
- Bridge Stock Item Stock Group



---

# ? Galaxy Schema

![Galaxy Schema](screenshots/Galaxy_schema.png)

---

# ?? Technologies Used

| Tool | Purpose |
|------|----------|
| Snowflake | Cloud Data Warehouse |
| dbt | Data Transformation |
| SQL | Data Modeling |
| Power BI | Dashboard Development |
| Git & GitHub | Version Control |

---

# ?? Dashboards

## 1?? Executive Overview

![Overview Dashboard](screenshots/overview_dashboard.png)

### KPIs

- Total Revenue
- Total Orders
- Average Order Value
- Total Customers

### Visuals

- How does revenue change over time?
- Which customer categories generate the highest sales?
- Revenue by Product

---

## 2?? Sales Dashboard

![Sales Dashboard](screenshots/sales_dashboard.png)

### Business Questions

- Which products categories generate the highest revenue?
- Which salespersons perform best?
- Quantity Sold per Stock Group?
- Average Order Value per Month
---

## 3?? Inventory Dashboard

![Inventory Dashboard](screenshots/inventory_dashboard.png)

### Business Questions

- How many products were purchased vs sold?
- Which products move the most?
- What are the most common transaction roles?
- Which suppliers provide the largest quantities?

---

## 4?? Invoice Dashboard

![Invoice Dashboard](screenshots/invoice_dashboard.png)

### Business Questions

- Total Invoice Revenue
- Average Invoice Value
- Top Customers by Invoice Revenue
- Most Profitable Products Category
- Invoice Revenue Trend

---

# ?? ETL Workflow

1. Load raw data into Snowflake.
2. Build staging models using dbt.
3. Clean and standardize source data.
4. Create dimensions.
5. Build fact tables.
6. Test models.
7. Generate documentation.
8. Connect Power BI to the warehouse.
9. Build interactive dashboards.

---

# ?? Business Insights

The dashboards help answer questions such as:

- Who are the top-performing salespersons?
- Which products generate the highest revenue?
- Which suppliers contribute the most inventory?
- How does inventory movement vary over time?
- Which customers generate the highest invoice value?
- What is the company's revenue trend?
- What is the average order value?
- What percentage of invoices have been delivered?

---

# ?? Repository Structure

```
Supply-Chain-Analytics
?
??? dbt_project
?   ??? models
?   ??? snapshots
?   ??? macros
?   ??? tests
?   ??? dbt_project.yml
?
??? powerbi
?   ??? Supply Chain Dashboard.pbix
?
??? screenshots
?   ??? architecture.png
?   ??? star_schema.png
?   ??? overview_dashboard.png
?   ??? sales_dashboard.png
?   ??? inventory_dashboard.png
?   ??? invoice_dashboard.png
?
??? README.md
??? .gitignore
```

---
