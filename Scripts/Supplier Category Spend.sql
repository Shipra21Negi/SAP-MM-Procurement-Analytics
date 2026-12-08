

WITH SupplierSpend AS
(
    SELECT
        h.LIFNR,
        SUM(p.NETWR) AS Total_Spend
    FROM raw.ekko AS h
    INNER JOIN raw.ekpo AS p
        ON h.EBELN = p.EBELN
    GROUP BY h.LIFNR
),
SupplierCategory AS
(
    SELECT
        LIFNR,
        Total_Spend,
        CASE
            WHEN Total_Spend >= 20000000 THEN 'High Spend'
            WHEN Total_Spend >= 10000000 THEN 'Medium Spend'
            ELSE 'Low Spend'
        END AS Supplier_Category
    FROM SupplierSpend
),
CategorySpend AS
(
	SELECT
		Supplier_Category,
		Sum(Total_Spend) AS Category_Total_Spend
	FROM SupplierCategory
	GROUP BY Supplier_Category
)
SELECT
    Supplier_Category,
    Category_Total_Spend,
	FORMAT(
        Category_Total_Spend * 100.0 /
        SUM(Category_Total_Spend) OVER (),
        'N2'
    ) AS Spend_Percentage
FROM CategorySpend
ORDER BY Category_Total_Spend DESC;