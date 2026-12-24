{# 中位推計と、ほかの前提の推計。取得したままの形 #}

select *
from read_csv(
    'data/WPP2024_Demographic_Indicators_*.csv.gz',
    header = true, all_varchar = true, quote = '"', union_by_name = true
)
