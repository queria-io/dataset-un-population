# 国連 世界人口推計

国連の世界人口推計（World Population Prospects 2024）です。世界の国・地域の 1950〜2100 年の人口、年齢構成、出生、死亡、平均寿命、国際移動を持ちます。

| テーブル | 内容 |
| --- | --- |
| `prospects.indicators` | 国・地域×推計の種類×年の人口と、出生・死亡・移動の指標 |
| `prospects.population_by_age` | 国・地域×年×年齢 5 歳階級の男女別人口（中位推計） |
| `prospects.locations` | 国・地域の一覧 |

## 出典と利用条件

- 出典: United Nations, Department of Economic and Social Affairs, Population Division (2024). World Population Prospects 2024（https://population.un.org/wpp/）
- ライセンス: [CC BY 3.0 IGO](https://creativecommons.org/licenses/by/3.0/igo/)。利用するときは国連を出典として示してください
- 列の名前を付け直し、表の形を整えています。値は変えていません

## 使い方

日本・インド・ナイジェリアの将来人口（中位推計、千人）:

```sql
SELECT country_code, year, population
FROM un_population.prospects.indicators
WHERE variant = 'Medium' AND country_code IN ('JPN', 'IND', 'NGA') AND year BETWEEN 2024 AND 2100
ORDER BY country_code, year;
```

日本の 65 歳以上の割合:

```sql
SELECT year, sum(population) FILTER (WHERE age_from >= 65) / sum(population) AS share_65_and_over
FROM un_population.prospects.population_by_age
WHERE country_code = 'JPN'
GROUP BY year
ORDER BY year;
```
