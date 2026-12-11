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

## Project Status
Standalone analytical SQL phase completed. SQL reporting views, Power BI data modelling, dashboard development and final project
documentation are the next milestones.

## Dataset
Synthetic SAP MM–structured data covering procurement transactions, material master records, inventory movements and material shortages.
Dataset source attribution and licence verification are pending.
