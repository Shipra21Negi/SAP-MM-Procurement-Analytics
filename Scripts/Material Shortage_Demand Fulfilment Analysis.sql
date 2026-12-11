
-------Identify Column Names and Data Types-------

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'raw'
    AND TABLE_NAME IN ('stockouts', 'sim_params');


-------TOP - Preview Sample Records-------

SELECT TOP 10 *
FROM raw.stockouts;


-------WHERE - Validate Zero Shortfall Records-------

SELECT
    COUNT(*) AS Zero_Shortfall_Records
FROM raw.stockouts
WHERE shortfall_qty = 0;


-------SUM - Overall Shortage Summary-------

SELECT
    SUM(demand_qty) AS Total_Demand,
    SUM(issued_qty) AS Total_Issued,
    SUM(shortfall_qty) AS Total_Shortfall
FROM raw.stockouts;


-------GROUP BY - Material Plant Summary-------

SELECT
    MATNR,
    WERKS,
    SUM(demand_qty) AS Total_Demand,
    SUM(issued_qty) AS Total_Issued,
    SUM(shortfall_qty) AS Total_Shortfall
FROM raw.stockouts
GROUP BY MATNR, WERKS;


-------LEFT JOIN - Materials Without Shortages-------

SELECT
    m.MATNR,
    m.WERKS
FROM raw.marc m
LEFT JOIN raw.stockouts s
    ON m.MATNR = s.MATNR
    AND m.WERKS = s.WERKS
WHERE s.MATNR IS NULL;


-------SUM and COUNT - Shortage Quantity and Events-------

SELECT
    MATNR,
    WERKS,
    SUM(shortfall_qty) AS Total_Shortfall,
    COUNT(*) AS Shortage_Events
FROM raw.stockouts
GROUP BY MATNR, WERKS
ORDER BY Total_Shortfall DESC;


-------CTE - Demand Fulfilment During Shortages-------

WITH MaterialShortage AS
(
    SELECT
        MATNR,
        WERKS,
        SUM(demand_qty) AS Total_Demand,
        SUM(issued_qty) AS Total_Issued,
        SUM(shortfall_qty) AS Total_Shortfall,
        COUNT(*) AS Shortage_Events
    FROM raw.stockouts
    GROUP BY MATNR, WERKS
)
SELECT
    MATNR,
    WERKS,
    Total_Demand,
    Total_Issued,
    Total_Shortfall,
    Shortage_Events,
    CAST(
        Total_Issued * 100.0
        / NULLIF(Total_Demand, 0)
        AS DECIMAL(10,2)
    ) AS Fulfilment_Percentage
FROM MaterialShortage
ORDER BY Fulfilment_Percentage ASC;


-------LEFT JOIN - Calculate Individual Shortfall Value-------

SELECT
    s.MATNR,
    s.WERKS,
    s.[date],
    s.shortfall_qty,
    p.unit_cost,
    s.shortfall_qty * p.unit_cost AS Shortfall_Value
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS;


-------Validation - Check JOIN Row Count-------

SELECT
    COUNT(*) AS Total_Joined_Records
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS;


-------Validation - Check Missing Unit Costs-------

SELECT
    COUNT(*) AS Missing_Unit_Cost
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS
WHERE p.unit_cost IS NULL;


-------SUM - Total Estimated Shortfall Value-------

SELECT
    SUM(s.shortfall_qty) AS Total_Shortfall,
    CAST(
        SUM(s.shortfall_qty * p.unit_cost)
        AS DECIMAL(18,2)
    ) AS Total_Shortfall_Value
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS;


-------Final Analysis - Shortfall Value by Material Plant-------

SELECT
    s.MATNR,
    s.WERKS,
    SUM(s.shortfall_qty) AS Total_Shortfall,
    COUNT(*) AS Shortage_Events,
    CAST(
        SUM(s.shortfall_qty * p.unit_cost)
        AS DECIMAL(18,2)
    ) AS Total_Shortfall_Value
FROM raw.stockouts s
LEFT JOIN raw.sim_params p
    ON s.MATNR = p.MATNR
    AND s.WERKS = p.WERKS
GROUP BY s.MATNR, s.WERKS
ORDER BY Total_Shortfall_Value DESC;
