---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: fisheries.production_by_country_annual
title:
  ja: 国別・魚種別の漁獲量と養殖の生産量
  en: Capture and aquaculture production by country and species
description:
  ja: |-
    魚・貝・えび・海藻などの、国ごとの漁獲量と養殖の生産量です。1 行が 1 つの魚種・国・水域・生産方法の 1 年です。

    - 国の生産量は、水域と生産方法（漁獲、淡水・汽水・海面の養殖）の行を足します。世界の合計の行は無いので、国の行を足して作ります
    - 重さは生きているときの重さ（トン）です。くじら・あざらし・わには頭数で、production_head に入ります
    - 種まで分けずに「その他の海産魚類」などで報告する国があり、魚種ごとの量は実際より少ないことがあります
  en: |-
    Capture and aquaculture production of fish, shellfish, seaweed and other aquatic species by country. One row is one species, country, fishing area, production source and year.

    - For a country total, add up the rows of the fishing areas and production sources (capture, and aquaculture in freshwater, brackish water and the sea). There is no world total, so add up the countries
    - Weights are live weight in tonnes. Whales, seals and crocodiles are counted in number, in production_head
    - Some countries report groups such as "Marine fishes NEI" instead of species, so figures by species can be lower than actual production
primary_key:
- species_code
- m49_code
- water_area_code
- production_source
- year
sources:
- fish-production
- aquaculture-value
- production
columns:
- name: species_code
  title:
    ja: 魚種コード
    en: Species code
  description:
    ja: FAO の 3 文字コード（ASFIS）。さんまは SAP
    en: FAO 3-alpha code (ASFIS). Pacific saury is SAP
  dimension: categorical
- name: species_name
  title:
    ja: 魚種
    en: Species
  description:
    ja: 英語の名前。英語の名前が無い魚種は空
    en: Name in English. Empty for species with no English name
  dimension: categorical
- name: scientific_name
  title:
    ja: 学名
    en: Scientific name
  description:
    ja: 種か、属・科などのまとまりの名前
    en: Name of the species, or of the genus, family or other group
  dimension: categorical
- name: m49_code
  title:
    ja: M49 コード
    en: M49 code
  description:
    ja: 国連の国・地域の番号。日本は 392。code.areas の m49_code と結合できる
    en: UN number of the country or area. Japan is 392. Joins to m49_code in code.areas
  dimension: categorical
- name: area_name
  title:
    ja: 国・地域
    en: Country or area
  description:
    ja: 英語の名前。漁獲は漁船の旗国
    en: Name in English. For capture, the flag state of the vessel
  dimension: categorical
- name: area_type
  title:
    ja: 国の種類
    en: Type of area
  description:
    ja: country は国・地域、former_country はソ連など今は無い国、other は国の分からない漁獲
    en: country, former_country (such as the USSR) or other (catch with no known country)
  dimension: categorical
- name: iso3_code
  title:
    ja: 国コード（3 文字）
    en: Country code (3-letter)
  description:
    ja: ISO 3166-1 alpha-3 の 3 文字コード。ザンジバル、国の分からない漁獲、一部の今は無い国は空
    en: ISO 3166-1 alpha-3 code. Empty for Zanzibar, catch with no known country and some former countries
  dimension: categorical
  entity: country
- name: iso2_code
  title:
    ja: 国コード 2 文字
    en: Two-letter country code
  description:
    ja: ISO 3166-1 alpha-2 の 2 文字コード
    en: ISO 3166-1 alpha-2 code
  dimension: categorical
  entity: country
- name: water_area_code
  title:
    ja: 水域コード
    en: Fishing area code
  description:
    ja: FAO の主要漁区の番号。北西太平洋は 61
    en: FAO major fishing area. Northwest Pacific is 61
  dimension: categorical
- name: water_area_name
  title:
    ja: 水域
    en: Fishing area
  description:
    ja: 英語の名前
    en: Name in English
  dimension: categorical
- name: production_source
  title:
    ja: 生産方法
    en: Production source
  description:
    ja: capture は漁獲、aquaculture_freshwater は淡水、aquaculture_brackishwater は汽水、aquaculture_marine は海面の養殖
    en: capture, aquaculture_freshwater, aquaculture_brackishwater or aquaculture_marine
  dimension: categorical
- name: year
  title:
    ja: 年
    en: Year
- name: production_t
  title:
    ja: 生産量
    en: Production
  description:
    ja: トン。生きているときの重さ。海藻はぬれた重さ
    en: Tonnes, live weight. Seaweed is in wet weight
- name: production_head
  title:
    ja: 頭数
    en: Number of animals
  description:
    ja: くじら・あざらし・わにの頭数。ほかの魚種は空
    en: Number of whales, seals and crocodiles. Empty for other species
- name: production_status
  title:
    ja: 生産量の種類
    en: Production status
  description:
    ja: official=公式、imputed=補完、estimated=推計、provisional=暫定、external=国際機関、negligible= 0.5 未満、suppressed=非公表
    en: official, imputed (filled in by FAO), estimated, provisional, external (from another international organization), negligible (above zero but below 0.5) or suppressed (not published)
  dimension: categorical
- name: value_usd
  title:
    ja: 養殖の生産額
    en: Aquaculture value
  description:
    ja: 米ドル。1984 年から。漁獲には無い
    en: US dollars, from 1984. Not available for capture
- name: value_status
  title:
    ja: 生産額の種類
    en: Value status
  description:
    ja: official・imputed・estimated・negligible・suppressed は生産量と同じ意味。missing は値なし
    en: official, imputed, estimated, negligible and suppressed as for production. missing means no value
  dimension: categorical
- name: source_url
  title:
    ja: 出典の URL
    en: Source URL
---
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
WHERE species_code = 'REV' AND iso3_code = 'JPN' AND year >= 2015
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
