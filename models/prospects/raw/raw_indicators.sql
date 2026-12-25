{# 中位推計と、ほかの前提の推計。国連が後から改定した国の行（_Update のファイル）も一緒に、取得したままの形で読む #}

select *
from read_csv(
    ['data/WPP2024_Demographic_Indicators_*.csv.gz', 'data/WPP2024_Demographic_Indicators_*_Update.csv'],
    header = true, all_varchar = true, quote = '"', union_by_name = true, filename = 'source_file'
)
