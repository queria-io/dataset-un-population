{# 5 歳階級・男女別の人口（中位推計）。国連が後から改定した国の行（_Update のファイル）も一緒に、取得したままの形で読む #}

select *
from read_csv(
    ['data/WPP2024_PopulationByAge5GroupSex_Medium.csv.gz', 'data/WPP2024_PopulationByAge5GroupSex_Medium_Update.csv'],
    header = true, all_varchar = true, quote = '"', union_by_name = true, filename = 'source_file'
)
