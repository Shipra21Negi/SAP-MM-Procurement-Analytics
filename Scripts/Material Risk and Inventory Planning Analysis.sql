/*
========================================================
MATERIAL RISK AND INVENTORY PLANNING ANALYSIS
Project: SAP MM Procurement & Inventory Analytics
========================================================

Business Objectives:
1. Review material planning parameters.
2. Calculate estimated lead time demand.
3. Compare planned and actual lead times.
4. Consolidate inventory, shortage and planning KPIs.
5. Identify material replenishment risks.
*/

-- 1. Review material planning parameters

SELECT
    MATNR,
    WERKS,
    base_daily_consumption,
    lead_time_days,
    unit_cost
FROM raw.sim_params;


-- 2. Calculate estimated lead time demand

SELECT
    MATNR,
    WERKS,
    base_daily_consumption,
    lead_time_days,
    base_daily_consumption * lead_time_days
        AS Lead_Time_Demand
FROM raw.sim_params
ORDER BY Lead_Time_Demand DESC;


-- 3. Calculate average actual lead time

SELECT
    m.MATNR,
    m.WERKS,
    AVG(
        CAST(
            DATEDIFF(day, h.AEDAT, m.BUDAT)
            AS DECIMAL(10,2)
        )
    ) AS Avg_Actual_Lead_Time
FROM raw.ekko h
INNER JOIN analytics.mseg_clean m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101'
GROUP BY m.MATNR, m.WERKS;


-- 4. Compare actual and planned lead times

;WITH ActualLeadTime AS
(
    SELECT
        m.MATNR,
        m.WERKS,
        AVG(
            CAST(
                DATEDIFF(day, h.AEDAT, m.BUDAT)
                AS DECIMAL(10,2)
            )
        ) AS Avg_Actual_Lead_Time
    FROM raw.ekko h
    INNER JOIN analytics.mseg_clean m
        ON h.EBELN = m.EBELN
    WHERE m.BWART = '101'
    GROUP BY m.MATNR, m.WERKS
)
SELECT
    a.MATNR,
    a.WERKS,
    CAST(a.Avg_Actual_Lead_Time AS DECIMAL(10,2))
        AS Avg_Actual_Lead_Time,
    p.lead_time_days AS Planned_Lead_Time,
    CAST(
        a.Avg_Actual_Lead_Time - p.lead_time_days
        AS DECIMAL(10,2)
    ) AS Lead_Time_Variance
FROM ActualLeadTime a
INNER JOIN raw.sim_params p
    ON a.MATNR = p.MATNR
    AND a.WERKS = p.WERKS
ORDER BY Lead_Time_Variance DESC;


-- 5. COALESCE function practice
-- Returns the first non-NULL value

SELECT
    COALESCE(NULL, 100) AS Result1,
    COALESCE(50, 100) AS Result2,
    COALESCE(0, 100) AS Result3;


-- 6. Consolidated material risk analysis
-- Aggregate each dataset before joining
-- to prevent duplication of transactional quantities.

;WITH MaterialMovement AS
(
    SELECT
        MATNR,
        WERKS,
        SUM(CASE WHEN BWART = '101'
            THEN MENGE ELSE 0 END) AS Total_GR_Quantity,
        SUM(CASE WHEN BWART = '261'
            THEN MENGE ELSE 0 END) AS Total_GI_Quantity
    FROM analytics.mseg_clean
    GROUP BY MATNR, WERKS
),
MaterialShortage AS
(
    SELECT
        MATNR,
        WERKS,
        SUM(shortfall_qty) AS Total_Shortfall,
        COUNT(*) AS Shortage_Events
    FROM raw.stockouts
    GROUP BY MATNR, WERKS
),
ActualLeadTime AS
(
    SELECT
        m.MATNR,
        m.WERKS,
        AVG(
            CAST(
                DATEDIFF(day, h.AEDAT, m.BUDAT)
                AS DECIMAL(10,2)
            )
        ) AS Avg_Actual_Lead_Time
    FROM raw.ekko h
    INNER JOIN analytics.mseg_clean m
        ON h.EBELN = m.EBELN
    WHERE m.BWART = '101'
    GROUP BY m.MATNR, m.WERKS
)

-- Final consolidated report

SELECT
    p.MATNR,
    p.WERKS,
    p.base_daily_consumption,
    p.lead_time_days AS Planned_Lead_Time,

    m.Total_GR_Quantity,
    m.Total_GI_Quantity,

    m.Total_GR_Quantity - m.Total_GI_Quantity
        AS Net_Movement,

    COALESCE(s.Total_Shortfall, 0)
        AS Total_Shortfall,

    COALESCE(s.Shortage_Events, 0)
        AS Shortage_Events,

    CAST(COALESCE(s.Total_Shortfall, 0) * p.unit_cost
        AS DECIMAL(18,2)) AS Estimated_Shortage_Value,

    CAST(p.base_daily_consumption * p.lead_time_days
        AS DECIMAL(18,2)) AS Lead_Time_Demand,

    CAST(a.Avg_Actual_Lead_Time
        AS DECIMAL(10,2)) AS Avg_Actual_Lead_Time,

    CAST(a.Avg_Actual_Lead_Time - p.lead_time_days
        AS DECIMAL(10,2)) AS Lead_Time_Variance

FROM raw.sim_params p

LEFT JOIN MaterialMovement m
    ON p.MATNR = m.MATNR
    AND p.WERKS = m.WERKS

LEFT JOIN MaterialShortage s
    ON p.MATNR = s.MATNR
    AND p.WERKS = s.WERKS

LEFT JOIN ActualLeadTime a
    ON p.MATNR = a.MATNR
    AND p.WERKS = a.WERKS

ORDER BY Estimated_Shortage_Value DESC;


