# AdventureWorks Analytics

Business Intelligence & Data Analytics project transforming AdventureWorks Cycles' raw star-schema sales data into decision-ready analytics — using SQL, Excel, and Power BI to build parallel dashboards that surface consistent KPIs for business review.

## 📌 Project Overview

AdventureWorks Cycles is a fictional multinational bike manufacturer. Sales, cost, and customer data live across disconnected tables — leadership lacks a single, reliable view of performance across products, customers, and territories.

This project consolidates that data into a clean, analysis-ready model and builds matching dashboards across multiple BI tools to compare tooling approaches while surfacing the same core metrics.

**Business Problem:** Data is siloed across tables and spreadsheets, with no consistent way to compare how different BI tools tell the same story.

**Outcome:** A clean, modeled dataset powering parallel dashboards (Excel, Power BI) — ready for business review and cross-tool evaluation.

## 🗂️ Repository Contents

| File | Description |
|---|---|
| `Adventure_Works.sql` | SQL script for data cleaning, type conversion, calendar field derivation, and 19+ KPI queries (sales, profit, cost, rankings, regional %) |
| `Dashborad_Final.xlsx` | Excel dashboard built with PivotTables, PivotCharts, and slicers on Fact_Sales |
| `Adven_PBI_Dash.pbix` | Power BI dashboard with DAX measures, star-schema relationships, and interactive slicers/cross-highlighting |

## 🗄️ Dataset & Data Architecture

A star-schema model anchored by `Fact_Sales` (18,484 order lines) connected to four dimension tables:

- **Fact_Sales** — 18,484 rows: quantity, unit price, cost, discount, sales amount
- **DimCustomer** — customer demographics and geographic attributes
- **DimDate** — 3,653 rows: calendar attributes, fiscal periods, date hierarchies
- **DimProduct** — 606 rows: product names, categories, subcategories, unit prices
- **DimSalesTerritory** — 12 rows: 11 regions across 7 countries with group classifications

### Data Preparation Steps
1. **Type Conversion** — `OrderDateKey` converted from text to true `Date` using `STR_TO_DATE` + `ALTER TABLE`
2. **Lookups & Joins** — Product name, unit price, and customer full name looked up from dimension tables into `Fact_Sales`
3. **Calendar Derivation** — Year, Month, Quarter, YearMonth, Weekday, Financial Month, and Financial Quarter derived for fiscal reporting
4. **Financial Calculations** — `SalesAmount`, `TotalProductCost`, and `Profit` calculated from price, quantity, discount, and cost fields

## 📊 Key Findings

- **$29.36M** total sales, **$9.00M** total profit (~30.6% margin)
- **2013** was the peak year at $16.35M — more than double every other complete year
- **Q3** is the strongest quarter (31% of annual sales), vs. a low of 18.8% in Q4
- **Bikes** drive 96.5% of sales ($28.32M), dwarfing Accessories and Clothing
- **Mountain-200 Black & Silver** line occupies the entire top-5 most-profitable-products list
- **Australia** leads all sales regions (36% share)
- Revenue is broad-based — top 10 customers each contribute a similar $12.9K–$13.3K

## 🛠️ Tools Used

- **SQL** — data cleaning, KPI queries
- **Excel** — PivotTables, PivotCharts, slicers
- **Power BI** — DAX measures, interactive visuals, cross-highlighting

## 👤 Author

Shubham Kumar
