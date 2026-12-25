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

毎週水曜に、FAOSTAT の一括ダウンロードの 3 ファイル（圧縮で約 310MB、展開すると約 3.2GB）から全期間を作り直します。1 件でも取得できないときは止まり、公開中のデータが残ります。

## 国の ISO コード

FAOSTAT の一括ダウンロードには ISO のコードが無いので、FishStat の国の一覧と M49 コードで対応させます。国が増えて `tests/country_codes.sql` が止まったら、`pipelines/fishstat.py` の URL を新しいバージョンに変えます。

## 統計を追加する

1. [一括ダウンロードの一覧](https://bulks-faostat.fao.org/production/datasets_E.json)でコードを確かめ、`pipelines/faostat.py` の `DOMAINS` に追加する
2. `models/` の `raw`・`stg`・`mart` にモデルを作り、FAO の印と単位は `stg` で読める語に変える
3. `code.areas`・`code.items` の `stg` と、`tests/` の一覧に追加する。`no_null_columns` は、知らない単位や印が届いたときにビルドを止める
