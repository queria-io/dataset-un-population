select *, 'https://population.un.org/wpp/' as source_url
from {{ ref('stg_population_by_age') }}
order by location_id, year, age_from
