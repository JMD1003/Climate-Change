SELECT
	  CASE
	  	   WHEN "Temperature" < 10 then 'Cold(<10C)'
		   WHEN "Temperature" between 10 and 15 then 'Moderate(10-15C)'
		   WHEN "Temperature" between 15 and 20 then 'Warm(15-20C)'
		   WHEN "Temperature" between 20 and 25 then 'Very Warm(20-25C)'
		   End as Temperature_Range,
		   "Extreme Weather Events",
		   Count(*) as Event_Count
from "Climate Change"."Combined Data"
where "Extreme Weather Events" <> 'None'
group by Temperature_Range, "Extreme Weather Events"
order by Temperature_Range, Event_Count desc;