**SAP MM Procurement & Inventory Analytics**

## Project Overview

An end-to-end procurement and inventory analytics project using SAP MM–structured synthetic data, SQL Server and Power BI.

The project focuses on transforming transactional procurement data into actionable business insights to support procurement decision-making, supplier management and inventory optimisation.

## Business Objectives
- Analyse procurement spend across suppliers.
- Identify monthly and annual spend trends.
- Evaluate year-on-year spend changes.
- Segment suppliers based on procurement spend.
- Assess supplier spend concentration.
- Analyse inventory movements and material shortages (planned).

## Tools and Technologies
- SAP MM–structured datasets
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI
- GitHub

## SQL Analysis Completed
- Purchase Order Analysis
- Supplier Spend Analysis
- Procurement Spend Trends
- Supplier Category Spend
- Supplier Spend Concentration Analysis
- Supplier Lead Time Analysis
- Inventory and Material Movement Analysis
- Material Shortage and Demand Fulfilment Analysis
- Material Risk and Inventory Planning Analysis

## Key Business Insights
- Total procurement spend: 144.12 million.
- Total purchase orders: 1,588.
- Total suppliers: 11.
- Top three suppliers account for 44.74% of total procurement spend.
- Medium-spend suppliers contribute 61.24% of overall procurement spend.
- Annual procurement spend decreased by 1.61% in 2024 and increased by 1.40% in 2025.
- Analysed lead times across 1,588 goods receipt records.
- Supplier V1009 has an average lead time of 31.10 days.
- Supplier V1007, the highest-spend supplier, has an average lead time of 25.73 days.
- No negative lead-time records were identified.
- Analysed 41,656 material movement records across 39 material-plant combinations.
- Identified no negative net movements over the analysis period.
- Material 100009 recorded consumption-to-receipt ratios above 98% at both plants, warranting further shortage analysis.
- Analysed 2,918 recorded shortage events affecting 38 of 39 material-plant combinations.
- Identified an estimated shortfall value of 11.34 million.
- Material 100009 accounts for 31.52% of total estimated shortfall value across both plants.
- Identified material shortage priorities using quantity, event frequency, demand fulfilment and estimated value.
- The top five material-plant combinations account for 57.92% of estimated shortage value.
- Material 100009 contributes 31.52% of estimated shortage value across both plants.
- Material 100016 at P002 has the highest positive lead time variance of 2.54 days.
- Consolidated inventory, shortage and planning KPIs enable material-level replenishment risk assessment.

## SQL Reporting Layer
- Developed four reusable SQL reporting views to support dynamic Power BI reporting:
- Procurement Transactions View
- Supplier Lead Time View
- Inventory Movement View
- Material Shortage View
The views retain transaction-level granularity to enable analysis across suppliers, materials, plants and time periods.
Core reporting KPIs were reconciled against the original SQL analytical results.

## Power BI Data Preparation
- Connected Power BI Desktop to SQL Server using Import mode.
- Imported four SQL reporting views and one material planning table.
- Validated data types across 42 columns.
- Performed data profiling across the entire dataset using Power Query.
- Completed row count reconciliation between SQL Server and Power BI for all five imported tables (47,789 records).
- Saved the initial Power BI project file locally.
  
## Power BI Data Modelling and Validation
- Developed a fact constellation model with four fact tables and three shared dimension tables.
- Created composite Material-Plant keys to establish accurate relationships across procurement, inventory and shortage data.
- Created Supplier and Date dimensions to support dynamic filtering and time-based analysis.
- Configured one-to-many relationships with single-direction filtering.
- Established active and inactive date relationships to support purchase order and goods receipt date analysis.
- Validated the data model through comprehensive source-to-report reconciliation.
  
## Power BI Inventory and Material Risk Analytics

Developed 13 additional DAX measures to support inventory movement analysis, material shortage assessment, demand fulfilment and material planning.

### Analytical Coverage

- Goods receipts, goods issues and net inventory movement
- Material shortage quantity, events and estimated shortage value
- Demand fulfilment and shortage percentages
- Planned versus actual replenishment lead time
- Lead time variance with blank-value handling
- Baseline lead time demand
- Consolidated material–plant risk and planning analysis

### Key Findings

| KPI | Result |
|---|---:|
| Total Goods Receipt Quantity | 1,496,015 |
| Total Goods Issue Quantity | 1,328,997 |
| Net Inventory Movement | 167,018 |
| Total Shortfall Quantity | 99,173 |
| Total Shortage Events | 2,918 |
| Estimated Shortage Value | 11,339,095.75 |
| Demand Fulfilment during Shortage Events | 4.98% |
| Unfulfilled Demand during Shortage Events | 95.02% |

Material 100009 accounts for approximately 31.52% of the total estimated shortage value across both plants, making it a priority for further material planning and replenishment investigation.

Positive aggregate net inventory movement alongside recorded shortages highlights the importance of replenishment timing and material availability.

### DAX Concepts Applied

SUM, COUNTROWS, DIVIDE, AVERAGE, SUMX, IF, ISBLANK, BLANK, row context, filter context and measure branching.

### Validation and Analytical Limitations

- Reconciled inventory movement and shortage KPIs against SQL results.
- Validated selected material–plant lead time and planning calculations.
- Shortage value represents estimated exposure rather than actual financial loss.
- Demand fulfilment metrics cover recorded shortage events only.
- Lead time demand excludes safety stock and uses static baseline parameters.
- Aggregate material quantities require consideration of units of measure.

### Project Status

SQL analytics, Power BI data modelling and all 26 core and advanced DAX measures have been implemented. Dashboard development and final project validation are the next milestones.

### Core Procurement KPIs
- Total procurement spend
- Total purchase order count
- Total supplier count
- Average purchase order value
- Average purchase orders per supplier
- Average actual supplier lead time

### Advanced Procurement Analytics
- Dynamic supplier spend contribution
- Previous year spend and year-over-year growth
- Top 3 supplier spend and concentration analysis
- Lead time analysis using purchase order and goods receipt dates
- Dynamic calculations using filter context and measure branching

### Key Findings
- Total procurement spend: 144.12 million
- Total purchase orders: 1,588
- Total suppliers: 11
- Top 3 supplier spend: 64.48 million
- Top 3 supplier concentration: 44.74%
- Average actual lead time: 21.83 days
- Average lead time for goods receipts recorded in 2026: 25.42 days

### DAX Functions Applied
`SUM`, `AVERAGE`, `DISTINCTCOUNTNOBLANK`, `DIVIDE`, `CALCULATE`, `ALL`, `REMOVEFILTERS`, `SAMEPERIODLASTYEAR`, `IF`, `ISBLANK`, `BLANK`, `TOPN`, `SUMX`, `USERELATIONSHIP`.

The measures support dynamic analysis across year, plant and supplier filters, according to their defined business logic.

## Validation Results
| Validation Check | Result | 
| Relationship key coverage | 11/11 passed |
| Filter behaviour | 12/12 passed |
| Monetary precision | 3/3 passed |
| SQL-to-Power BI KPI reconciliation | 8/8 passed |

## Power BI – Procurement and Supplier Analytics Dashboard

Developed an interactive procurement dashboard using SQL reporting views, a dimensional data model and reusable DAX measures.

### Dashboard Features

- Five executive KPIs: Total Spend, PO Count, Supplier Count, Annual YoY Spend Growth and Top 3 Supplier Spend Share.
- Dynamic annual YoY calculation and comparison title.
- Interactive Year, Plant and Supplier slicers.
- Monthly procurement spend trends and annual spend comparison.
- Dynamic Top 5 supplier ranking by spend.
- Supplier performance table with spend, PO count, spend contribution and average actual lead time.
- Conditional formatting using data bars.

### Key Business Findings

- Total procurement spend: 144.12M across 1,588 purchase orders and 11 suppliers.
- Annual spend remained relatively stable between 2023 and 2025.
- Procurement spend increased by 1.40% in 2025 following a 1.61% decline in 2024.
- The top three suppliers account for 44.74% of overall spend.
- The top five suppliers account for 68.46% of overall spend.
- Average actual procurement lead time is 21.83 days.

### Validation and Limitations

- Dashboard baseline KPIs reconciled against SQL analytical results.
- Dynamic supplier rankings, concentration calculations and YoY measures validated across selected filter scenarios.
- Missing prior-year procurement data returns blank rather than misleading growth percentages.
- Actual lead time represents PO creation to goods receipt posting duration, not on-time delivery performance.
- Dataset currency is not explicitly confirmed.
- Annual YoY KPI compares full calendar years.

### Dashboard Preview
Dashboard image reference included in the copyable content.

## Project Status
- Data preparation and validation: Completed
- SQL procurement and inventory analysis: Completed
- SQL reporting views: Completed
- Power BI data modelling: Next stage
- DAX measures and dashboard development: Planned

## Dataset
Synthetic SAP MM–structured data covering procurement transactions, material master records, inventory movements and material shortages.
Dataset source attribution and licence verification are pending.
