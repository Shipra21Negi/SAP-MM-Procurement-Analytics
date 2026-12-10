-------DISTINCT - Identify movement types-------

SELECT DISTINCT BWART
FROM analytics.mseg_clean
ORDER BY BWART;


-------COUNT and SUM - Movement type summary-------

SELECT
    BWART,
    COUNT(*) AS Movement_Count,
    SUM(MENGE) AS Total_Quantity
FROM analytics.mseg_clean
GROUP BY BWART;


-------Conditional Aggregation - GR and GI-------

SELECT
    MATNR,
    WERKS,
    SUM(CASE WHEN BWART = '101'
        THEN MENGE ELSE 0 END) AS Total_GR_Quantity,
    SUM(CASE WHEN BWART = '261'
        THEN MENGE ELSE 0 END) AS Total_GI_Quantity
FROM analytics.mseg_clean
GROUP BY MATNR, WERKS;


-------CTE - Calculate Net Inventory Movement-------

WITH MaterialMovement AS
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
)
SELECT
    MATNR,
    WERKS,
    Total_GR_Quantity,
    Total_GI_Quantity,
    Total_GR_Quantity - Total_GI_Quantity
        AS Net_Movement
FROM MaterialMovement
ORDER BY Net_Movement DESC;


-------WHERE - Identify Negative Net Movements-------

WITH MaterialMovement AS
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
)
SELECT
    MATNR,
    WERKS,
    Total_GR_Quantity,
    Total_GI_Quantity,
    Total_GR_Quantity - Total_GI_Quantity
        AS Net_Movement
FROM MaterialMovement
WHERE Total_GR_Quantity - Total_GI_Quantity < 0
ORDER BY Net_Movement ASC;


-------NULLIF and CAST - Consumption Percentage-------

WITH MaterialMovement AS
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
)
SELECT
    MATNR,
    WERKS,
    Total_GR_Quantity,
    Total_GI_Quantity,
    Total_GR_Quantity - Total_GI_Quantity
        AS Net_Movement,
    CAST(
        Total_GI_Quantity * 100.0
        / NULLIF(Total_GR_Quantity, 0)
        AS DECIMAL(10,2)
    ) AS Consumption_Percentage
FROM MaterialMovement
ORDER BY Consumption_Percentage DESC;


