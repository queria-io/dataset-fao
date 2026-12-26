"""国連食糧農業機関（FAO）の統計のデータパイプライン。

1. faostat: FAOSTAT の一括ダウンロードから、農産物・林産物の CSV を取得する
2. fishstat: FishStat の漁業・養殖業の生産量と、魚種・水域・国の一覧を取得する
3. dbt: dbt ビルド
"""

import logging
import shutil
from pathlib import Path

from dbt.cli.main import dbtRunner

from pipelines import faostat, fishstat

logging.basicConfig(level=logging.INFO, format="%(message)s")

DATA = Path("data")


def fetch():
    # 前回のファイルが混ざらないように、毎回空にしてから取得する
    shutil.rmtree(DATA, ignore_errors=True)
    DATA.mkdir()
    faostat.run(DATA)
    fishstat.run(DATA)


def dbt_build():
    dbt = dbtRunner()
    for command in (["deps"], ["build"], ["docs", "generate"]):
        if not dbt.invoke(command).success:
            raise SystemExit(f"dbt {' '.join(command)} failed")


if __name__ == "__main__":
    fetch()
    dbt_build()
