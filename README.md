# 国連食糧農業機関（FAO）の農産物統計

[FAOSTAT](https://www.fao.org/faostat/en/) の、農作物と畜産物の生産・生産者価格・輸出入を、国どうしで比べられるテーブルにしたデータセットです。生産と輸出入は 1961 年から、生産者価格は 1991 年からあります。

## 出典と利用条件

- 出典: Food and Agriculture Organization of the United Nations (FAO), FAOSTAT。国の ISO コードと地域は、同じ FAO の [FishStat](https://www.fao.org/fishery/en/collection/capture) の国の一覧から付けています
- ライセンスは CC BY 4.0 で、[FAO の統計データベースの利用条件](https://www.fao.org/contact-us/terms/db-terms-of-use)が加わります
- 企業・製品・サービスの宣伝には使えません。FAO が特定の企業・製品・サービスを推奨しているように見せることもできません
- 引用の書き方は FAO が決めています。更新の年は `code.domains` で確かめられます

  > FAO. 2025. FAOSTAT: Production: Crops and livestock products. [Accessed on 26 December 2026]. https://www.fao.org/faostat/en/#data/QCL Licence: CC-BY-4.0.

- 列の名前と表の形を変え、1,000 頭・1,000 個・1,000 米ドル単位の値を 1 頭・1 個・1 米ドル単位に、1 頭あたりグラムの値をキログラムにそろえています
- 日本語の題名と説明は FAO の公式の翻訳ではありません。FAO はこのデータセットの作成に関わっていません

## テーブル

| テーブル | 内容 |
| --- | --- |
| [`agriculture.crop_production_by_country_annual`](models/agriculture/mart/crop_production_by_country_annual.md) | 農作物の生産量・収穫面積・収量 |
| `agriculture.livestock_and_processed_production_by_country_annual` | 家畜の頭数、肉・乳・卵、植物油や砂糖などの加工品 |
| `agriculture.producer_prices_by_country_annual` | 年ごとの生産者価格と指数 |
| `agriculture.producer_prices_by_country_monthly` | 月ごとの生産者価格 |
| `agriculture.trade_by_country_annual` | 輸入・輸出の量と金額 |
| `code.areas` | 国・地域の一覧 |
| `code.items` | 品目の一覧 |
| `code.domains` | 収録した統計と更新日 |

## 使い方

日本と韓国のキャベツの生産量:

```sql
SELECT year, country_code, production_t, production_status
FROM fao.agriculture.crop_production_by_country_annual
WHERE item_code = '358' AND country_code IN ('JPN', 'KOR') AND year >= 2012
ORDER BY year, country_code;
```

同じ品目の生産・価格・輸入を並べる:

```sql
SELECT c.area_name, c.production_t, p.price_usd_per_t, t.import_quantity_t
FROM fao.agriculture.crop_production_by_country_annual AS c
LEFT JOIN fao.agriculture.producer_prices_by_country_annual AS p USING (item_code, area_code, year)
LEFT JOIN fao.agriculture.trade_by_country_annual AS t USING (item_code, area_code, year)
WHERE item_code = '358' AND year = 2023 AND c.area_type = 'country'
ORDER BY c.production_t DESC NULLS LAST
LIMIT 10;
```

## 注意

- 国の行と、世界・地域などの合計の行が同じテーブルにあります。国だけを比べるときは `area_type = 'country'` に絞ります
- China（FAO の国コード 351）は本土・香港・マカオ・台湾の合計で、`area_type` は `aggregate` です。`CN` は本土だけを指します
- 国の公式の値と、FAO の推計や補完が混ざります。どちらかは `status` の列で分かります
- 品目の範囲が途中で変わる国があります。日本のキャベツの生産量は 2011 年まではくさいを含みます
- 国・地域の名前と区分は FAO のものをそのまま使っています
