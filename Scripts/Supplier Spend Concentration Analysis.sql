--------Supplier Spend Concentration Analysis-------


WITH SupplierSpend AS
(
	SELECT
		h.LIFNR,
		sum(p.netwr) AS Total_Spend
	FROM raw.ekko as h
	INNER JOIN raw.ekpo as p
		ON h.EBELN = p.EBELN
		GROUP BY h.LIFNR
)
SELECT
	LIFNR,
	Total_Spend,
	SUM(Total_Spend) OVER (ORDER BY Total_Spend DESC) AS Cumulative_Spend,
	SUM(Total_Spend) OVER (ORDER BY Total_Spend DESC) * 100 / SUM(Total_Spend) OVER() AS Cumulative_Spend_Perecentage
FROM SupplierSpend
ORDER BY Total_Spend DESC;