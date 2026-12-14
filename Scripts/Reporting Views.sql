
/*========================================================
PROJECT: SAP MM Procurement & Inventory Analytics
TOPIC: SQL Reporting Views
PURPOSE: Create reusable reporting datasets for Power BI
========================================================*/


------- VIEW 1: PROCUREMENT TRANSACTIONS -------

CREATE OR ALTER VIEW analytics.vw_ProcurementTransactions AS

SELECT
    h.EBELN,
    m.EBELP,
    h.LIFNR,
    h.AEDAT AS PO_Date,
    m.MATNR,
    m.WERKS,
    m.MENGE,
    m.MEINS,
    m.NETPR,
    m.NETWR
FROM raw.ekko h
INNER JOIN raw.ekpo m
    ON h.EBELN = m.EBELN;
GO


------- Validate Procurement Transactions -------

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT EBELN) AS Total_PO_Count,
    SUM(NETWR) AS Total_Procurement_Spend
FROM analytics.vw_ProcurementTransactions;

-- Expected: 1588 | 1588 | 144117284.42


------- Supplier Spend Using View -------

SELECT
    LIFNR,
    SUM(NETWR) AS Total_Supplier_Spend
FROM analytics.vw_ProcurementTransactions
GROUP BY LIFNR
ORDER BY Total_Supplier_Spend DESC;
GO


------- VIEW 2: SUPPLIER LEAD TIME -------

CREATE OR ALTER VIEW analytics.vw_SupplierLeadTime AS

SELECT
    h.EBELN,
    m.EBELP,
    h.LIFNR,
    m.MATNR,
    m.WERKS,
    h.AEDAT AS PO_Date,
    m.BUDAT AS GR_Date,
    DATEDIFF(day, h.AEDAT, m.BUDAT) AS Actual_Lead_Time
FROM raw.ekko h
INNER JOIN analytics.mseg_clean m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101';
GO


------- Average Supplier Lead Time -------

SELECT
    LIFNR,
    COUNT(DISTINCT EBELN) AS Total_PO_Count,
    CAST(
        AVG(CAST(Actual_Lead_Time AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Lead_Time
FROM analytics.vw_SupplierLeadTime
GROUP BY LIFNR
ORDER BY Average_Lead_Time DESC;
GO


------- VIEW 3: INVENTORY MOVEMENT -------

CREATE OR ALTER VIEW analytics.vw_InventoryMovement AS

SELECT
    MATNR,
    WERKS,
    BUDAT AS Movement_Date,
    BWART,
    MENGE,

    CASE WHEN BWART = '101' THEN MENGE
         ELSE 0 END AS GR_Quantity,

    CASE WHEN BWART = '261' THEN MENGE
         ELSE 0 END AS GI_Quantity,

    CASE
        WHEN BWART = '101' THEN MENGE
        WHEN BWART = '261' THEN -MENGE
        ELSE 0
    END AS Net_Movement

FROM analytics.mseg_clean
WHERE BWART IN ('101', '261');
GO


------- Validate Inventory Movement -------

SELECT
    COUNT(*) AS Total_Records,
    SUM(GR_Quantity) AS Total_GR_Quantity,
    SUM(GI_Quantity) AS Total_GI_Quantity,
    SUM(Net_Movement) AS Total_Net_Movement
FROM analytics.vw_InventoryMovement;

-- Expected: 41656 | 1496015 | 1328997 | 167018
GO


------- VIEW 4: MATERIAL SHORTAGE -------

CREATE OR ALTER VIEW analytics.vw_MaterialShortage AS

SELECT
    s.MATNR,
    s.WERKS,
    s.date AS Shortage_Date,
    s.demand_qty,
    s.issued_qty,
    s.shortfall_qty,
    p.unit_cost,
    CAST(s.shortfall_qty * p.unit_cost
        AS DECIMAL(18,2)) AS Estimated_Shortage_Value
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS;
GO


------- Validate Material Shortage -------

SELECT
    COUNT(*) AS Total_Shortage_Events,
    SUM(shortfall_qty) AS Total_Shortfall_Quantity,
    SUM(Estimated_Shortage_Value)
        AS Total_Estimated_Shortage_Value
FROM analytics.vw_MaterialShortage;

-- Expected: 2918 | 99173 | 11339095.75


------- Validate Column Counts for All Views -------

SELECT
    TABLE_NAME AS View_Name,
    COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'analytics'
AND TABLE_NAME IN
(
    'vw_ProcurementTransactions',
    'vw_SupplierLeadTime',
    'vw_InventoryMovement',
    'vw_MaterialShortage'
)
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;


------- Validate Missing Unit Costs -------

SELECT COUNT(*) AS Missing_Unit_Cost
FROM analytics.vw_MaterialShortage
WHERE unit_cost IS NULL;

-- Expected: 0


/*========================================================
KEY LEARNINGS

1. SQL Views store reusable query definitions.
2. CREATE OR ALTER VIEW supports rerunnable scripts.
3. Transaction-level granularity enables dynamic reporting.
4. CASE WHEN separates GR and GI quantities.
5. Multiple JOIN conditions preserve material-plant accuracy.
6. INFORMATION_SCHEMA.COLUMNS provides metadata.
7. KPI reconciliation validates reporting consistency.

BUSINESS FINDINGS

- Total procurement spend: 144.12 million.
- Total purchase orders: 1,588.
- Total active suppliers in PO data: 11.
- Total inventory movement records: 41,656.
- Total shortage events: 2,918.
- Estimated shortage value: 11.34 million.

LIMITATIONS

- Actual lead time measures PO-to-GR posting duration,
  not on-time delivery.
- Net movement does not represent closing inventory.
- Estimated shortage value is not actual financial loss.
- Shortage data does not represent all demand transactions.
- Quantities across materials may have different units.
- Currency is not verified.

NEXT STAGE

Power BI data modelling, relationships, DAX measures
and interactive dashboard development.
========================================================*/