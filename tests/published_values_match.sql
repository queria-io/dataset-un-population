-- 表の値が、国連「World Population Prospects 2024」の公表値と一致することを検証する。結果が0行ならテスト成功。
-- 年齢別の値（千人）を足すので、丸めの差を 0.01 千人まで許す。データセットを WPP の新しい改訂に替えるときは、その改訂の値に直す。
--
-- 1 行が 1 つの公表値。source_url はその値が載っているページ、expected は公表値、
-- actual は表から同じ条件で読んだ値。値が違う行と、表に行が無い (actual が NULL) 行を返す。
-- 公表値を足すときは、公表元で値を確かめてから行を足す。

WITH published (label, source_url, expected, actual) AS (
    VALUES
    (
        'WPP 2024 世界の総人口 2024年（千人）',
        'https://population.un.org/wpp/',
        8161972.572,
        (SELECT sum(p.population) FROM {{ ref('population_by_age') }} AS p
            INNER JOIN {{ ref('locations') }} AS l USING (location_id)
            WHERE l.name = 'World' AND p.year = 2024)
    ),
    (
        'WPP 2024 日本の総人口 2024年（千人）',
        'https://population.un.org/wpp/',
        123753.041,
        (SELECT sum(population) FROM {{ ref('population_by_age') }}
            WHERE country_code = 'JPN' AND year = 2024)
    ),
    (
        'WPP 2024 改定（2026年1月）トーゴの総人口 2024年（千人）',
        'https://population.un.org/wpp/assets/Files/WPP2024_Release-Note-rev1.pdf',
        8406.558,
        (SELECT population FROM {{ ref('indicators') }}
            WHERE country_code = 'TGO' AND variant = 'Medium' AND year = 2024)
    )
)

SELECT label, source_url, expected, actual
FROM published
WHERE actual IS NULL OR abs(actual - expected) > 0.01
