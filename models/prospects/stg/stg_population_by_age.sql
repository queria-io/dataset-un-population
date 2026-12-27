select
    cast(LocID as integer) as location_id,
    ISO3_code as iso3_code,
    ISO3_code as country_code,
    cast(Time as integer) as year,
    AgeGrp as age_group,
    cast(AgeGrpStart as integer) as age_from,
    cast(PopMale as double) as population_male,
    cast(PopFemale as double) as population_female,
    cast(PopTotal as double) as population
from {{ ref('raw_population_by_age') }}
-- 改定のファイルにある国は、改定のファイルの行だけを使う
qualify source_file like '%/_Update.csv' escape '/' = bool_or(source_file like '%/_Update.csv' escape '/') over (partition by LocID)
