SELECT
    "Country",
    "City",
    AVG("Air Quality Index") as "Average AQI",
    ROUND(AVG("Population Exposure"), 0) as "Total Population Exposure",
    ROUND(AVG("Temperature"), 2) as "Average Temperature"
FROM "Climate Change"."Combined Data"
WHERE TO_DATE("Date", 'MM/DD/YYYY') BETWEEN DATE '2025-03-03' AND DATE '2025-03-07'
GROUP BY "Country", "City"
HAVING AVG("Air Quality Index") > 100
ORDER BY "Average AQI"
LIMIT 5;