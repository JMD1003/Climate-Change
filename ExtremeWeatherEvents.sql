SELECT 
    "Country",
    "City",
    "Extreme Weather Events",
    "Population Exposure",
    "Economic Impact Estimate",
    "Infrastructure Vulnerability Score",
    "Date"
FROM "Climate Change"."Combined Data"
WHERE "Extreme Weather Events" <> 'None'
    AND TO_DATE("Date", 'MM/DD/YYYY') BETWEEN DATE '2025-03-03' AND DATE '2025-03-07'
ORDER BY TO_DATE("Date", 'MM/DD/YYYY'), "Country", "City", "Extreme Weather Events";