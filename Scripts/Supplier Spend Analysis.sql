--------GROUP BY + SUM — Supplier-wise spend--------
SELECT
    h.LIFNR,
    SUM(p.NETWR) AS Total_Spend
FROM raw.ekko AS h
INNER JOIN raw.ekpo AS p
    ON h.EBELN = p.EBELN
GROUP BY h.LIFNR
ORDER BY Total_Spend DESC;

--------FORMAT — Display spend with two decimals--------
SELECT
    FORMAT(SUM(NETWR), 'N2') AS Total_Spend
FROM raw.ekpo;

--------CTE + OVER() — Calculate supplier spend percentage--------
WITH SupplierSpend AS
(
    SELECT
        h.LIFNR,
        SUM(p.NETWR) AS Total_Spend
    FROM raw.ekko AS h
    INNER JOIN raw.ekpo AS p
        ON h.EBELN = p.EBELN
    GROUP BY h.LIFNR
)
SELECT
    LIFNR,
    Total_Spend,
    FORMAT(
        Total_Spend * 100.0 / SUM(Total_Spend) OVER (),
        'N2'
    ) AS Spend_Percentage
FROM SupplierSpend
ORDER BY Total_Spend DESC;

--------TOP — Find the top three suppliers--------
SELECT TOP 3
    h.LIFNR,
    SUM(p.NETWR) AS Total_Spend
FROM raw.ekko AS h
INNER JOIN raw.ekpo AS p
    ON h.EBELN = p.EBELN
GROUP BY h.LIFNR
ORDER BY Total_Spend DESC;
