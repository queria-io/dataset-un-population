{# 5 歳階級・男女別の人口（中位推計）。取得したままの形 #}

select *
from read_csv(
    'data/WPP2024_PopulationByAge5GroupSex_Medium.csv.gz',
    header = true, all_varchar = true, quote = '"'
)
