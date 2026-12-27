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

## 読むときの注意

各国が発表する人口と、対象にする地域が違う国があります（[国連の資料](https://www.un.org/development/desa/pd/sites/www.un.org.development.desa.pd/files/undesa_pd_2024_wpp-data_sources.pdf)）。

- モルドバは沿ドニエストルを含みます。含まない世界銀行の値より 2024 年で約 26% 多くなります
- パキスタンはアザド・カシミールとギルギット・バルティスタンを含みます
- イスラエルは東エルサレムに住むアラブ系の人を含まず、パレスチナに住むイスラエル国民を含みます。パレスチナはその逆です
- モロッコは西サハラを含みません。コモロはマヨットを含みません

トーゴの中位推計は、国連が 2026 年 1 月に改定した値です（[改定の説明](https://population.un.org/wpp/assets/Files/WPP2024_Release-Note-rev1.pdf)）。2022 年の人口は 909 万人から 807 万人に下がりました。低位・高位などほかの推計と、世界・地域の合計は改定されていないので、トーゴでは中位推計とほかの推計を比べられません。

ほかの国は、2024 年版の後の人口調査や各国の改定を反映していません。

## 使い方

日本・インド・ナイジェリアの将来人口（中位推計、千人）:

```sql
SELECT iso3_code, year, population
FROM un_population.prospects.indicators
WHERE variant = 'Medium' AND iso3_code IN ('JPN', 'IND', 'NGA') AND year BETWEEN 2024 AND 2100
ORDER BY iso3_code, year;
```

日本の 65 歳以上の割合:

```sql
SELECT year, sum(population) FILTER (WHERE age_from >= 65) / sum(population) AS share_65_and_over
FROM un_population.prospects.population_by_age
WHERE iso3_code = 'JPN'
GROUP BY year
ORDER BY year;
```

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
