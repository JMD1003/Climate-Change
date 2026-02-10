create table "Climate Change"."Combined Data" as
SELECT * FROM "Climate Change"."Australia"
union
SELECT * FROM "Climate Change"."Brazil"
union
SELECT * FROM "Climate Change"."Canada"
union
SELECT * FROM "Climate Change"."Germany"
union
SELECT * FROM "Climate Change"."India"
union
SELECT * FROM "Climate Change"."South Africa"
union
SELECT * FROM "Climate Change"."USA"

