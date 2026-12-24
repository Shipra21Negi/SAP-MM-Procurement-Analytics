# SAP MM Procurement & Inventory Analytics

## 1. Project Overview
An end-to-end procurement and inventory analytics project using SAP MM–structured synthetic data, SQL Server and Power BI.
The project demonstrates how transactional procurement and inventory data can be transformed into actionable business insights through SQL analytics, dimensional data modelling, DAX calculations and interactive dashboards.

### Business Objectives
- Analyse procurement spend, supplier concentration and purchasing trends.
- Evaluate supplier lead times and procurement performance indicators.
- Analyse inventory movements, material shortages and estimated financial exposure.
- Identify material-level replenishment risks and planning discrepancies.
- Support data-driven procurement and inventory management decisions.

## 2. Tools & Technologies
| Technology | Application |
| SAP MM–structured data | Procurement and inventory business processes |
| SQL Server & SSMS | Data preparation, validation and analytical queries |
| Power Query | Data transformation and profiling |
| Power BI | Dimensional modelling and interactive reporting |
| DAX | Dynamic KPIs and business calculations |
| GitHub | Version control and project documentation |

## 3. Dataset & Data Architecture
The project uses synthetic SAP MM–structured data covering purchase orders, material master records, material movements, shortage events and planning parameters.
| Source Table | Description |
| EKKO | Purchase order header |
| EKPO | Purchase order item |
| MARA | General material master |
| MARC | Plant-specific material master |
| MSEG | Material movement records |
| Stockouts | Recorded material shortage events |
| Sim_Params | Material planning and simulation parameters |

### Project Workflow
SAP MM Synthetic Data → SQL Server → Data Cleaning & Validation → SQL Analytics & Reporting Views → Power Query → Dimensional Data Model → DAX Measures → Power BI Dashboards

## 4. SQL Analytics & Reporting Layer
Developed SQL analytical queries covering:
- Purchase order and supplier spend analysis.
- Monthly and annual procurement trends.
- Supplier spend segmentation and concentration.
- Supplier lead time analysis.
- Inventory and material movement analysis.
- Material shortages and demand fulfilment.
- Consolidated material risk and inventory planning analysis.

### SQL Techniques Applied
`JOIN`, `GROUP BY`, `CASE WHEN`, `CTE`, `OVER`, `PARTITION BY`, `RANK`, `LAG`, `DATEDIFF`, `CAST`, `NULLIF`, `COALESCE` and SQL views.

### Reusable Reporting Views
Four transaction-level SQL views were developed to support dynamic Power BI reporting:
| Reporting View | Records |
| Procurement Transactions | 1,588 |
| Supplier Lead Time | 1,588 |
| Inventory Movement | 41,656 |
| Material Shortage | 2,918 |

## 5. Power BI Data Preparation & Modelling
- Connected Power BI to SQL Server using Import mode.
- Imported four reporting views and one material planning table.
- Validated data types across 42 source columns and reconciled 47,789 imported records.
- Developed a fact constellation schema with four fact tables and three shared dimension tables.
- Created composite material-plant keys, supplier and calendar dimensions.
- Configured one-to-many relationships with single-direction filtering.
- Implemented active and inactive date relationships for purchase order and goods receipt date analysis.
- Created a Month Start calculated column to enable continuous monthly timelines.

### Data Model
![Power BI Data Model](screenshots/Power%20BI%20Data%20Model.png)

## 6. DAX & Business Calculations
Developed 30 reusable DAX measures across procurement, supplier, inventory and material risk analytics.
| Analytical Area | Measures |
| Core and advanced procurement analytics | 13 |
| Inventory and material risk analytics | 13 |
| Dynamic procurement dashboard calculations | 4 |
| **Total** | **30** |

### DAX Concepts Applied
- Row context, filter context and measure branching.
- Aggregation and iterator functions.
- Dynamic supplier ranking and concentration.
- Time intelligence and year-over-year calculations.
- Filter modification and inactive relationship activation.
- Variables, conditional logic and blank-value handling.

**Key DAX functions:** `SUM`, `SUMX`, `AVERAGE`, `COUNTROWS`, `DISTINCTCOUNTNOBLANK`, `DIVIDE`, `CALCULATE`, `ALL`, `REMOVEFILTERS`, `TOPN`, `SAMEPERIODLASTYEAR`, `USERELATIONSHIP`, `IF`, `ISBLANK`, `MAX`, `DATE`, `FORMAT` and `VAR/RETURN`.

## 7. Procurement & Supplier Analytics Dashboard
An interactive dashboard designed to monitor procurement spend, supplier concentration, purchasing trends and lead time indicators.
![Procurement Dashboard](screenshots/Procurement%20and%20Supplier%20Analytics%20Dashboard.png)

### Dashboard Features
- Five executive KPIs with dynamic annual YoY growth.
- Interactive Year, Plant and Supplier slicers.
- Monthly and annual procurement spend trends.
- Dynamic Top 5 supplier ranking.
- Supplier-level spend, purchase order count, spend contribution and actual lead time.
- Conditional formatting using data bars.

### Key Business Findings
| KPI | Result |
| Total Procurement Spend | 144.12M |
| Total Purchase Orders | 1,588 |
| Total Suppliers | 11 |
| Average Actual Lead Time | 21.83 days |
| Top 3 Supplier Spend | 64.48M |
| Top 3 Supplier Concentration | 44.74% |
| Top 5 Supplier Concentration | 68.46% |
| 2025 YoY Spend Growth | +1.40% |

**Business Insights**
- Annual procurement spend remained relatively stable between 2023 and 2025.
- Spend declined by 1.61% in 2024 before increasing by 1.40% in 2025.
- Medium-spend suppliers contribute approximately 61.24% of overall procurement spend.
- Supplier V1007 represents the highest procurement spend, with an average actual lead time of 25.73 days.
- Supplier concentration highlights potential dependency requiring further sourcing and risk assessment.

## 8. Inventory & Material Risk Dashboard
An interactive dashboard designed to assess inventory movement, shortage exposure and material-level replenishment risks.
![Inventory and Material Risk Dashboard](screenshots/Inventory%20and%20Material%20Risk%20Dashboard.png)

### Dashboard Features
- Five executive inventory and shortage KPIs.
- Interactive Year, Plant and Material slicers.
- Monthly goods receipt and goods issue trends.
- Annual estimated shortage value comparison.
- Dynamic Top 5 material-plant combinations by shortage value.
- Detailed material risk table with planned versus actual lead times.
- Data bars and rule-based conditional formatting.

### Key Business Findings
| KPI | Result |
| Total Goods Receipt Quantity | 1,496,015 |
| Total Goods Issue Quantity | 1,328,997 |
| Net Inventory Movement | 167,018 |
| Total Shortfall Quantity | 99,173 |
| Total Shortage Events | 2,918 |
| Estimated Shortage Value | 11.34M |
| Shortage Event Fulfilment | 4.98% |
| Affected Material-Plant Combinations | 38 of 39 |

**Business Insights**
- Estimated shortage exposure declined from 5.29M in 2023 to 1.95M in 2024 before increasing to 4.10M in 2025.
- Material 100009 accounts for approximately 31.52% of total estimated shortage exposure across both plants.
- The five highest-exposure material-plant combinations account for approximately 57.92% of total estimated shortage value.
- Positive aggregate net inventory movement alongside recorded shortages highlights the importance of material-level availability and replenishment timing.
- Planned versus actual lead time comparisons identify planning discrepancies requiring further investigation.

## 9. Data Validation & Quality Assurance
| Validation Check | Result |
| SQL-to-Power BI row count reconciliation | Passed |
| Relationship key coverage | 11/11 passed |
| Data model filter behaviour | 12/12 passed |
| Monetary precision checks | 3/3 passed |
| SQL-to-Power BI KPI reconciliation | 8/8 passed |
| Procurement dashboard baseline and selected dynamic filter tests | Passed |
| Inventory dashboard focused filter scenarios | 3/3 passed |

Validation included source-to-report reconciliation, relationship integrity, dynamic rankings, time-based calculations and material-plant filtering.

## 10. Analytical Limitations
- The project uses synthetic data rather than live SAP ERP transactions.
- Actual lead time represents the duration from PO creation to goods receipt posting, not on-time delivery performance.
- Net inventory movement does not represent closing stock because opening inventory balances are unavailable.
- Estimated shortage value represents financial exposure rather than confirmed financial loss.
- Demand fulfilment metrics cover recorded shortage events only.
- Planning parameters are static and lead time demand excludes safety stock.
- Aggregated material quantities require consideration of units of measure.
- Currency denomination has not been independently confirmed.
- Annual YoY procurement growth compares full calendar years.

## 11. Repository Structure
| Folder | Contents |
| `Scripts/` | SQL analytical queries and reporting views |
| `powerbi/` | DAX measures, calculated columns and model validation scripts |
| `screenshots/` | Power BI data model and dashboard previews |
| `README.md` | Project overview, methodology and business findings |

## 12. Project Status
- Data preparation and validation — Completed
- SQL procurement and inventory analytics — Completed
- SQL reporting views — Completed
- Power BI dimensional data modelling — Completed
- DAX measures and calculated columns — Completed
- Procurement and Supplier Dashboard — Completed
- Inventory and Material Risk Dashboard — Completed
- Final project quality review and portfolio documentation — In progress

## 13. Dataset Attribution
Synthetic SAP MM–structured dataset.
Original dataset source attribution and licence verification are pending final review.

## Author
**Shipra Negi**
Procurement & Supply Chain Professional | 17+ Years of Industry Experience | SAP MM | SQL | Power BI | CPP | Lean Six Sigma Green Belt
This portfolio project combines procurement domain expertise with SQL-based analytics, dimensional data modelling and business intelligence to support data-driven supply chain decision-making.
