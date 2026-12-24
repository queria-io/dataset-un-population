-- 国・地域 ID ごとに 1 行
select location_id, count(*) as n
from {{ ref('locations') }}
group by all
having count(*) > 1
