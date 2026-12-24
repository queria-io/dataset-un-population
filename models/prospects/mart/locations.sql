select * from {{ ref('stg_locations') }} order by location_id
