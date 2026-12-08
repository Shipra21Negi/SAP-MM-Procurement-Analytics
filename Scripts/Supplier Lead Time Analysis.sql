

-------IN Operator - Identify available date fields-------

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'raw'
    AND TABLE_NAME IN ('ekko', 'ekpo', 'mseg')
    AND DATA_TYPE IN ('date', 'datetime', 
                      'datetime2', 'smalldatetime');


-------DATEDIFF() - Actual PO lead time-------

SELECT
    h.EBELN,
    h.LIFNR,
    h.AEDAT AS PO_Date,
    m.BUDAT AS GR_Date,
    DATEDIFF(day, h.AEDAT, m.BUDAT)
        AS Actual_Lead_Time
FROM raw.ekko AS h
INNER JOIN analytics.mseg_clean AS m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101';


-------AVG() - Average lead time by supplier-------

SELECT
    h.LIFNR,
    COUNT(DISTINCT h.EBELN) AS Total_PO_Count,
    AVG(CAST(DATEDIFF(day, h.AEDAT, m.BUDAT)
        AS DECIMAL(10,2))) AS Avg_Lead_Time
FROM raw.ekko AS h
INNER JOIN analytics.mseg_clean AS m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101'
GROUP BY h.LIFNR
ORDER BY Avg_Lead_Time DESC;


-------ROUND(), CAST() and FORMAT() - Comparison-------

SELECT
    ROUND(31.096153, 2) AS Rounded_Value,
    CAST(31.096153 AS DECIMAL(10,2)) AS Decimal_Value,
    FORMAT(31.096153, 'N2') AS Formatted_Value;


-------CAST() - Average lead time with 2 decimals-------

SELECT
    h.LIFNR,
    COUNT(DISTINCT h.EBELN) AS Total_PO_Count,
    CAST(
        AVG(CAST(DATEDIFF(day, h.AEDAT, m.BUDAT)
            AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Avg_Lead_Time
FROM raw.ekko AS h
INNER JOIN analytics.mseg_clean AS m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101'
GROUP BY h.LIFNR
ORDER BY Avg_Lead_Time DESC;


-------Data Validation - Negative lead times-------

SELECT
    h.EBELN,
    h.LIFNR,
    h.AEDAT AS PO_Date,
    m.BUDAT AS GR_Date,
    DATEDIFF(day, h.AEDAT, m.BUDAT)
        AS Actual_Lead_Time
FROM raw.ekko AS h
INNER JOIN analytics.mseg_clean AS m
    ON h.EBELN = m.EBELN
WHERE m.BWART = '101'
    AND m.BUDAT < h.AEDAT;

