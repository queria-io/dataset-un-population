-- 1 行が 1 国・地域の 1 年の 1 年齢階級
select location_id, year, age_from, count(*) as n
from {{ ref('population_by_age') }}
group by all
having count(*) > 1
