---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: forestry.production_and_trade_by_country_annual
title:
  ja: 国別の木材・紙などの生産量と輸出入
  en: Production and trade of wood and paper products by country
description:
  ja: |-
    丸太・製材・合板・木炭・パルプ・紙などの、国ごとの生産量と輸出入の量・金額です。1 行が 1 品目の 1 国・地域の 1 年です。

    - 丸太や製材などの合計の品目と、針葉樹・広葉樹などの内訳の品目が並びます。足すときは同じ段の品目だけを選びます
    - 量の単位は quantity_unit の列（m3 か t）で、品目ごとに決まっています
    - 国だけを比べるときは area_type を country に絞ります
  en: |-
    Production, imports and exports of roundwood, sawnwood, panels, charcoal, pulp, paper and other forest products by country. One row is one item, one country or area and one year.

    - Totals such as roundwood and sawnwood are listed with their parts, such as coniferous and non-coniferous. When adding up, choose items of the same level
    - The unit of quantities is in quantity_unit (m3 or t) and is fixed for each item
    - To compare countries, keep only the rows where area_type is country
primary_key:
- item_code
- area_code
- year
sources:
- forestry
- fish-production
columns:
- name: item_code
  title:
    ja: 品目コード
    en: Item code
  description:
    ja: FAO の品目番号。丸太の合計は 1861
    en: FAO item number. Roundwood is 1861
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
- name: quantity_unit
  title:
    ja: 量の単位
    en: Unit of quantities
  description:
    ja: m3 か t。家具など金額だけの品目は空
    en: m3 or t. Empty for items with values only, such as furniture
  dimension: categorical
- name: production
  title:
    ja: 生産量
    en: Production
  description:
    ja: 丸太は森林から伐り出した量（樹皮を除く）。輸出入だけの品目は空
    en: For roundwood, the volume removed from forests, without bark. Empty for items with trade only
- name: import_quantity
  title:
    ja: 輸入量
    en: Import quantity
- name: export_quantity
  title:
    ja: 輸出量
    en: Export quantity
- name: import_value_usd
  title:
    ja: 輸入額
    en: Import value
  description:
    ja: 米ドル
    en: US dollars
- name: export_value_usd
  title:
    ja: 輸出額
    en: Export value
  description:
    ja: 米ドル
    en: US dollars
- name: production_status
  title:
    ja: 生産量の種類
    en: Production status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、external はほかの国際機関の値、forecast は見込み
    en: official, estimated, imputed (filled in by FAO), external (from another international organization) or forecast
  dimension: categorical
- name: import_quantity_status
  title:
    ja: 輸入量の種類
    en: Import quantity status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、external はほかの国際機関の値
    en: official, estimated, imputed (filled in by FAO) or external (from another international organization)
  dimension: categorical
- name: export_quantity_status
  title:
    ja: 輸出量の種類
    en: Export quantity status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、external はほかの国際機関の値
    en: official, estimated, imputed (filled in by FAO) or external (from another international organization)
  dimension: categorical
- name: import_value_status
  title:
    ja: 輸入額の種類
    en: Import value status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、external はほかの国際機関の値、missing は値なし
    en: official, estimated, imputed (filled in by FAO) or external (from another international organization). missing means no value
  dimension: categorical
- name: export_value_status
  title:
    ja: 輸出額の種類
    en: Export value status
  description:
    ja: official は公式の値、estimated は推計、imputed は補完、external はほかの国際機関の値
    en: official, estimated, imputed (filled in by FAO) or external (from another international organization)
  dimension: categorical
- name: source_url
  title:
    ja: 出典の URL
    en: Source URL
---
# 国別の木材・紙などの生産量と輸出入

## 国どうしを比べる

2024 年の産業用丸太の生産量が多い国:

```sql
SELECT area_name, production, quantity_unit, production_status
FROM fao.forestry.production_and_trade_by_country_annual
WHERE item_code = '1865' AND year = 2024 AND area_type = 'country'
ORDER BY production DESC NULLS LAST
LIMIT 10;
```

## 品目の段

合計の品目と内訳の品目が同じテーブルにあります。主な品目の関係は次のとおりです。

- 丸太 1861（針葉樹 1862、広葉樹 1863）
  - 燃料用 1864
  - 産業用 1865（針葉樹 1866、広葉樹 1867）
- 製材 1872（針葉樹 1632、広葉樹 1633）
- 木質パネル 1873
- 木材パルプ 1875
- 紙・板紙 1876
- 木炭 1630、木質ペレット 1693

名前に `(export/import)` が付く品目は輸出入だけ、`(removals)` が付く品目は生産量だけです。`(1961-1997)` のような年が付く品目は、その年の範囲にだけ値があります。ほかの品目は `fao.code.items` の `has_forestry` で探せます。

## 日本の木材統計との違い

産業用丸太（1865）の日本の値は、2012 年までは農林水産省の木材統計の素材生産量と同じです。2013 年からは素材生産量より 100 万〜220 万 m3 多くなっています。たとえば 2023 年は、素材生産量の 2,064.7 万 m3 に対して 2,261.9 万 m3 です。

国ごとに範囲が違うことがあります。前の年から値が大きく動いた所は、その国の統計で範囲を確かめてください。

## 公式の値は約 3 分の 1

2022〜2024 年の国の生産量のうち、公式の値は 30〜35% です。残りは FAO の推計・補完か、ほかの国際機関の値です。公式の値だけを使うときは `production_status = 'official'` で絞ります。

## 国の数え方

China（FAO の国コード 351）は本土・香港・マカオ・台湾の合計で、`area_type` は `aggregate` です。本土だけの行は `China, mainland` です。
