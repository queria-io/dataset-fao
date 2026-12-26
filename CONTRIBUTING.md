# ビルドと更新

```bash
git clone https://github.com/queria-io/dataset-shared.git shared
uv sync
scripts/build.sh   # fdl clone → python main.py → fdl commit
```

公開せずに確かめるときは、手元の DuckDB ファイルに作ります。

```bash
uv run python -c "import main; main.fetch()"
uv run dbt build --profiles-dir ci
```

毎週水曜に、FAOSTAT の一括ダウンロードの 4 ファイル（圧縮で約 330MB、展開すると約 3.5GB）と FishStat の 2 ファイル（圧縮で約 9MB）から全期間を作り直します。1 件でも取得できないときは止まり、公開中のデータが残ります。

## 国の ISO コード

FAOSTAT の一括ダウンロードには ISO のコードが無いので、FishStat の国の一覧と M49 コードで対応させます。対応しない国が増えると `tests/country_codes.sql` が止まります。

## FishStat の新しいバージョン

FishStat は毎年 3 月ごろに `GlobalProduction_2026.1.0.zip` のような名前で公開されます。一覧が無いので、`pipelines/fishstat.py` が今年と前の年の番号を新しい順に試し、最初に見つかったものを使います。

## 統計を追加する

1. [一括ダウンロードの一覧](https://bulks-faostat.fao.org/production/datasets_E.json)でコードを確かめ、`pipelines/faostat.py` の `DOMAINS` に追加する
2. `models/` の `raw`・`stg`・`mart` にモデルを作り、FAO の印と単位は `stg` で読める語に変える
3. `code.areas`・`code.items` の `stg` と、`tests/` の一覧に追加する。`no_null_columns` は、知らない単位や印が届いたときにビルドを止める
