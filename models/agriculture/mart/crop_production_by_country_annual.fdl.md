---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: agriculture.crop_production_by_country_annual
title:
  ja: 国別の農作物の生産量・収穫面積・収量
  en: Crop production, area harvested and yield by country
description:
  ja: |-
    穀物・野菜・果物などの農作物の、国ごとの生産量・収穫面積・収量です。1 行が 1 品目の 1 国・地域の 1 年です。

    - 国だけを比べるときは area_type を country に絞ります。世界と地域の合計のほか、China（本土・香港・マカオ・台湾の合計）の行もあります
    - 国の公式の値が無い年は推計や補完の値です。どちらかは列名が _status で終わる列で分かります
    - 途中で品目の範囲が変わる国があります。日本の Cabbages の生産量は 2011 年まで白菜を含みます。くわしくはこのテーブルのガイドにあります
  en: |-
    Production, area harvested and yield of cereals, vegetables, fruit and other crops by country. One row is one item, one country or area and one year.

    - To compare countries, keep only the rows where area_type is country. There are rows for the world and regions, and for China, which adds up the mainland, Hong Kong, Macao and Taiwan
    - Years without an official figure hold estimated or imputed values. The columns ending in _status tell which
    - The scope of an item changes over time in some countries. Cabbages in Japan include Chinese cabbage in production up to 2011. See this table's guide
primary_key:
- item_code
- area_code
- year
sources:
- production
- fish-production
columns:
- name: item_code
  title:
    ja: 品目コード
    en: Item code
  description:
    ja: FAO の品目番号。キャベツは 358
    en: FAO item number. Cabbages are 358
  dimension: categorical
- name: item_name
  title:
    ja: 品目
    en: Item
  description:
    ja: 英語の名前
    en: Name in English
  dimension: categorical
- name: area_code
  title:
    ja: FAO の国コード
    en: FAO area code
  description:
    ja: FAO の国・地域の番号。日本は 110
    en: FAO number of the country or area. Japan is 110
  dimension: categorical
- name: area_name
  title:
    ja: 国・地域
    en: Country or area
  description:
    ja: 英語の名前
    en: Name in English
  dimension: categorical
- name: area_type
  title:
    ja: 国か合計か
    en: Country or aggregate
  description:
    ja: country は国・地域、former_country はソ連など今は無い国、aggregate は世界・地域などの合計
    en: country, former_country (such as the USSR) or aggregate (the world, regions and other groups)
  dimension: categorical
- name: iso3_code
  title:
    ja: 国コード（3 文字）
    en: Country code (3-letter)
  description:
    ja: ISO 3166-1 alpha-3 の 3 文字コード。合計と一部の今は無い国は空
    en: ISO 3166-1 alpha-3 code. Empty for aggregates and some former countries
  dimension: categorical
  entity: country
- name: iso2_code
  title:
    ja: 国コード 2 文字
    en: Two-letter country code
  description:
    ja: ISO 3166-1 alpha-2 の 2 文字コード。合計と一部の今は無い国は空
    en: ISO 3166-1 alpha-2 code. Empty for aggregates and some former countries
  dimension: categorical
  entity: country
- name: year
  title:
    ja: 年
    en: Year
- name: production_t
  title:
    ja: 生産量
    en: Production
  description:
    ja: トン
    en: Tonnes
- name: area_harvested_ha
  title:
    ja: 収穫面積
    en: Area harvested
  description:
    ja: ヘクタール
    en: Hectares
- name: yield_kg_per_ha
  title:
    ja: 収量
    en: Yield
  description:
    ja: 1 ヘクタールあたりの生産量。単位はキログラム
    en: Production per hectare, in kilograms
- name: production_status
  title:
    ja: 生産量の種類
    en: Production status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、unofficial は非公式の値、external はほかの機関の値、missing は値なし、not_collected は未収集
    en: official, estimated, imputed (filled in by FAO), unofficial, external (from another organization) missing (no value) or not_collected
  dimension: categorical
- name: area_harvested_status
  title:
    ja: 収穫面積の種類
    en: Area harvested status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、unofficial は非公式の値、external はほかの機関の値、missing は値なし、not_collected は未収集
    en: official, estimated, imputed (filled in by FAO), unofficial, external (from another organization) missing (no value) or not_collected
  dimension: categorical
- name: yield_status
  title:
    ja: 収量の種類
    en: Yield status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、unofficial は非公式の値、external はほかの機関の値、missing は値なし、not_collected は未収集
    en: official, estimated, imputed (filled in by FAO), unofficial, external (from another organization) missing (no value) or not_collected
  dimension: categorical
- name: source_url
  title:
    ja: 出典の URL
    en: Source URL
---
# 国別の農作物の生産量・収穫面積・収量

## 国どうしを比べる

2023 年のキャベツの生産量が多い国:

```sql
SELECT area_name, production_t, yield_kg_per_ha, production_status
FROM fao.agriculture.crop_production_by_country_annual
WHERE item_code = '358' AND year = 2023 AND area_type = 'country'
ORDER BY production_t DESC NULLS LAST
LIMIT 10;
```

よく使う品目のコード: 小麦 15、米 27、とうもろこし 56、ばれいしょ 116、大豆 236、キャベツ 358、レタス 372、トマト 388、きゅうり 397、たまねぎ 403、にんじん 426、バナナ 486、りんご 515、ぶどう 560。ほかは `fao.code.items` で探せます。FAO の品目は日本の統計より広いことがあります。たとえば 372 はレタスとチコリ、426 はにんじんとかぶの合計です。

## 日本のキャベツは途中で範囲が変わる

品目 358（Cabbages）の日本の値を農林水産省の作物統計と比べると、範囲が 2 回変わっています。

| 年 | 生産量 | 収穫面積 |
| --- | --- | --- |
| 2005 年まで | キャベツとはくさい | キャベツとはくさい |
| 2006〜2011 年 | キャベツとはくさい | キャベツだけ |
| 2012 年から | キャベツだけ | キャベツだけ |

- 生産量は 2011 年の 227 万トンから 2012 年の 144 万トンに減りますが、範囲の違いによるものです
- 2006〜2011 年の収量は、2 品目の生産量をキャベツだけの面積で割った値なので、実際より大きくなっています

ほかの国と品目は確かめていません。前の年から値が大きく動いた所は、その国の統計で範囲を確かめてください。

## 最新の年は推計が多い

最新の年は、公式の値が届く前の国を FAO が推計・補完しています。たとえば日本のキャベツの 2024 年は補完の値（`imputed`）で、作物統計の値とは違います。公式の値だけを使うときは `production_status = 'official'` で絞ります。

`missing` の行は、FAO が値なしとした年です。0 ではありません。

## 合計を自分で作るとき

- 国の合計は `area_type IN ('country', 'former_country')` で足します。ソ連やユーゴスラビアなど、分かれる前の国の行を落とすと、1991 年までの合計が小さくなります
- 品目の合計には、FAO がまとめた品目（`Vegetables Primary` など。`fao.code.items` の `is_aggregate`）を使うか、それを除いて足します
