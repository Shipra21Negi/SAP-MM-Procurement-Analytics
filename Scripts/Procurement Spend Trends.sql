--------YEAR() and MONTH() — Extract date information--------
SELECT
    AEDAT,
    YEAR(AEDAT) AS PO_Year,
    MONTH(AEDAT) AS PO_Month
FROM raw.ekko;

--------Monthly procurement spend--------
SELECT
    YEAR(h.AEDAT) AS PO_Year,
    MONTH(h.AEDAT) AS PO_Month,
    SUM(p.NETWR) AS Monthly_Spend
FROM raw.ekko AS h
INNER JOIN raw.ekpo AS p
    ON h.EBELN = p.EBELN
GROUP BY
    YEAR(h.AEDAT),
    MONTH(h.AEDAT)
ORDER BY
    PO_Year,
    PO_Month;

--------Annual procurement spend--------
SELECT
    YEAR(h.AEDAT) AS PO_Year,
    SUM(p.NETWR) AS Annual_Spend
FROM raw.ekko AS h
INNER JOIN raw.ekpo AS p
    ON h.EBELN = p.EBELN
GROUP BY YEAR(h.AEDAT)
ORDER BY PO_Year;

--------LAG() — Retrieve previous year's spend--------
WITH AnnualSpend AS
(
    SELECT
        YEAR(h.AEDAT) AS PO_Year,
        SUM(p.NETWR) AS Annual_Spend
    FROM raw.ekko AS h
    INNER JOIN raw.ekpo AS p
        ON h.EBELN = p.EBELN
    GROUP BY YEAR(h.AEDAT)
)
SELECT
    PO_Year,
    Annual_Spend,
    LAG(Annual_Spend) OVER (ORDER BY PO_Year)
        AS Previous_Year_Spend
FROM AnnualSpend
ORDER BY PO_Year;

--------CTE + LAG() — Calculate year-on-year growth--------
WITH AnnualSpend AS
(
    SELECT
        YEAR(h.AEDAT) AS PO_Year,
        SUM(p.NETWR) AS Annual_Spend
    FROM raw.ekko AS h
    INNER JOIN raw.ekpo AS p
        ON h.EBELN = p.EBELN
    GROUP BY YEAR(h.AEDAT)
),
SpendWithPreviousYear AS
(
    SELECT
        PO_Year,
        Annual_Spend,
        LAG(Annual_Spend) OVER (ORDER BY PO_Year)
            AS Previous_Year_Spend
    FROM AnnualSpend
)
SELECT
    PO_Year,
    Annual_Spend,
    Previous_Year_Spend,
    FORMAT(
        (Annual_Spend - Previous_Year_Spend)
        / NULLIF(Previous_Year_Spend, 0) * 100.0,
        'N2'
    ) AS YoY_Growth_Percentage
FROM SpendWithPreviousYear
ORDER BY PO_Year;