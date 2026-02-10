SELECT "Country",
		AVG("Temperature") as Avg_Temperature
FROM "Climate Change"."Combined Data"
group by "Country"
Order by Avg_Temperature desc;