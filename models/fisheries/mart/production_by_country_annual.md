# 国別・魚種別の漁獲量と養殖の生産量

## 国どうしを比べる

2024 年のさんまの生産量が多い国:

```sql
SELECT area_name, sum(production_t) AS production_t
FROM fao.fisheries.production_by_country_annual
WHERE species_code = 'SAP' AND year = 2024
GROUP BY area_name
ORDER BY production_t DESC NULLS LAST
LIMIT 10;
```

よく使う魚種のコード:

- 魚: さんま SAP、まさば MAS、まいわし CHP、かたくちいわし JAN、まあじ JJM、ぶり AMJ、まだい REV、かつお SKJ、くろまぐろ（太平洋）PBF、びんなが ALB、めばち BET、きはだ YFT、しろざけ CHU、まだら PCO、すけとうだら ALK、にほんうなぎ ELJ
- 貝・いか・海藻: ほたてがい JSC、まがき OYG、するめいか SQJ、まこんぶ LNJ、わかめ UDP、のり PRT

ほかは `fao.code.species` を学名か英語の名前で探します。

## 漁獲と養殖を分ける

`production_source` が `capture` の行が漁獲、`aquaculture_` で始まる行が養殖です。養殖には 1984 年から生産額（`value_usd`）があります。

```sql
SELECT year, production_source, sum(production_t) AS production_t, sum(value_usd) AS value_usd
FROM fao.fisheries.production_by_country_annual
WHERE species_code = 'REV' AND country_code = 'JPN' AND year >= 2015
GROUP BY ALL
ORDER BY year, production_source;
```

## 魚介類の合計を作る

FAO の年報の「水産動物」の合計は、藻類と、くじら・わに・真珠・さんごなどを除いた合計です。`fao.code.species` の `yearbook_group = 'aquatic_animal'` に絞ると同じ範囲になります。

```sql
SELECT p.area_name, sum(p.production_t) AS production_t
FROM fao.fisheries.production_by_country_annual AS p
INNER JOIN fao.code.species AS s USING (species_code)
WHERE s.yearbook_group = 'aquatic_animal' AND p.year = 2024
GROUP BY p.area_name
ORDER BY production_t DESC NULLS LAST
LIMIT 10;
```

## 日本の漁業・養殖業生産統計との違い

- さんま・まいわし・すけとうだら・まだい（養殖）・のり（養殖）などは、農林水産省の値とほぼ同じです
- 2024 年の日本の値の多くは、百トン単位に丸められています
- かつお・まぐろ類・さけは、農林水産省の値と違います。たとえば 2023 年のかつおは、農林水産省の 192,219 トンに対して 189,304 トンです
- 漁獲は、漁船の旗国の生産量に数えます

## 国の数え方

- China は本土だけです。香港・マカオ・台湾は別の行にあります
- タンザニアは、本土とザンジバルが別の行です
- 国の分からない漁獲は `area_type = 'other'` の行にあります。世界の合計にはこの行も足します
- ソ連やユーゴスラビア（どちらも 1991 年まで）など、今は無い国の行があります。昔の世界の合計にはこの行も足します

## 値が空の行と 0 の行

- `production_status = 'suppressed'` は国が公表していない値で、空です。FAO の元のファイルでは 0 になっています
- `production_status = 'negligible'` は 0 より大きく 0.5 トン未満の値で、0 が入ります
