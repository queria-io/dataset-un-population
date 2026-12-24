-- 年齢別の合計が、指標の表の人口（中位推計、7 月 1 日）と合う（丸めの差は 0.1 千人まで）
select a.location_id, a.year, a.population, i.population as expected
from (
    select location_id, year, sum(population) as population
    from {{ ref('population_by_age') }}
    group by all
) a
join {{ ref('indicators') }} i using (location_id, year)
where i.variant = 'Medium' and abs(a.population - i.population) > 0.1
