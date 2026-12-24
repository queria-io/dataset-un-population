-- 1 行が 1 国・地域の 1 推計の 1 年
select location_id, variant, year, count(*) as n
from {{ ref('indicators') }}
group by all
having count(*) > 1
