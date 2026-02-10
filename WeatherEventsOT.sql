SELECT 
    TO_CHAR(TO_DATE("Date", 'MM/DD/YYYY'), 'Month') as Month_Name,
    COUNT(*) as Event_Count
FROM "Climate Change"."Combined Data"
WHERE "Extreme Weather Events" <> 'None'
GROUP BY TO_CHAR(TO_DATE("Date", 'MM/DD/YYYY'), 'Month')
ORDER BY MIN(TO_DATE("Date", 'MM/DD/YYYY'));