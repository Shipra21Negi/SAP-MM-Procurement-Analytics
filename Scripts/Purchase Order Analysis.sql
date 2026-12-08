---------JOIN — Combine PO header and item tables---------
SELECT
    h.EBELN,
    h.LIFNR,
    h.AEDAT,
    p.MATNR,
    p.WERKS,
    p.MENGE,
    p.NETWR
FROM raw.ekko AS h
INNER JOIN raw.ekpo AS p
    ON h.EBELN = p.EBELN;

---------COUNT — Count records and unique POs---------
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT EBELN) AS Unique_PO_Count
FROM raw.ekpo;


---------GROUP BY + HAVING — Find POs with multiple items---------
SELECT
    EBELN,
    COUNT(*) AS Item_Count
FROM raw.ekpo
GROUP BY EBELN
HAVING COUNT(*) > 1;

---------SUM — Calculate total procurement spend---------
SELECT
    SUM(NETWR) AS Total_Procurement_Spend
FROM raw.ekpo;