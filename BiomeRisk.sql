select
	"Biome Type",
	count(*) as "Total Records",
	count(distinct concat("Country", "City")) as "Locations Affected",
	count(case when "Extreme Weather Events" != 'None' then 1 end) as "Extreme Weather Count",
	STRING_AGG(Distinct "Extreme Weather Events", ',') as "Event Types",
	Round(avg("Temperature"), 1) as "Average Temperature",
	sum("Economic Impact Estimate") as "Total Economic Impact Estimate",
	Round(avg("Infrastructure Vulnerability Score"), 0) as "Average Vulnerability"
from "Climate Change"."Combined Data"
where TO_DATE("Date", 'MM/DD/YYYY') BETWEEN DATE '2025-03-03' AND DATE '2025-03-07'
group by "Biome Type"
	