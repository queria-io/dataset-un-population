select distinct
    cast(LocID as integer) as location_id,
    Location as name,
    ISO3_code as iso3_code,
    ISO3_code as country_code,
    ISO2_code as iso2_code,
    LocTypeName as location_type,
    cast(ParentID as integer) as parent_id
from {{ ref('raw_indicators') }}
