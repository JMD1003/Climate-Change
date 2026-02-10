SELECT
    TO_CHAR(TO_DATE("Date", 'FMMM/FMDD/YYYY'), 'Month') AS Month_Name,
    AVG("Temperature") as Avg_Temperature
FROM "Climate Change"."Combined Data"
GROUP BY TO_CHAR(TO_DATE("Date", 'FMMM/FMDD/YYYY'), 'Month'),
    EXTRACT(MONTH FROM TO_DATE("Date", 'FMMM/FMDD/YYYY'))
ORDER BY EXTRACT(MONTH FROM TO_DATE("Date", 'FMMM/FMDD/YYYY'))