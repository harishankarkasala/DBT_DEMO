WITH datedim as
(
select

to_timestamp(STARTED_AT) STARTED_AT,
DATE(to_timestamp(STARTED_AT)) DATE_STARTED_AT,
HOUR(to_timestamp(STARTED_AT)) HOUR_STARTED_AT,
CASE WHEN
DAYNAME(to_timestamp(STARTED_AT)) IN ('Sat','Sun')
THEN 'Weekend' ELSE 'Business Day' END AS Day_Type,
CASE 
WHEN
MONTH(to_timestamp(STARTED_AT)) IN (12,1,2) THEN 'WINTER'
WHEN MONTH(to_timestamp(STARTED_AT)) IN (3,4,5) THEN 'SPRING'
WHEN MONTH(to_timestamp(STARTED_AT)) IN (6,7,8) THEN 'SUMMER'
ELSE 'AUTUMN' END AS Season
from
{{ source('demo', 'bike') }}
)

select * FROM datedim