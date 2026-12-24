select *, 'https://population.un.org/wpp/' as source_url
from {{ ref('stg_indicators') }}
order by location_id, variant, year
