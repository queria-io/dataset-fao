"""FishStat の漁業・養殖業の生産量と生産額、魚種・水域・国の一覧を取得する。

FishStat は毎年 3 月ごろに、バージョンの番号が付いた zip で公開される。一覧が無いので、新しい番号から順に試す。
FAOSTAT の一括ダウンロードには ISO の国コードが無いので、国の一覧は FAOSTAT の国にも M49 コードで対応させる。
"""

import json
import urllib.error
from datetime import date
from pathlib import Path

from pipelines.download import extract, open_url

URL = "https://www.fao.org/fishery/static/Data/{}_{}.zip"
PATCHES = (2, 1, 0)


def exists(url: str) -> bool:
    try:
        with open_url(url):
            return True
    except urllib.error.HTTPError as error:
        if error.code == 404:
            return False
        raise


def latest(name: str) -> str:
    year = date.today().year
    urls = (URL.format(name, f"{y}.1.{patch}") for y in (year, year - 1) for patch in PATCHES)
    found = next(filter(exists, urls), None)
    if found is None:
        raise RuntimeError(f"FishStat の {name} が見つからない")
    return found


def run(out: Path) -> None:
    updated = extract(
        latest("GlobalProduction"),
        {
            "Global_production_quantity.csv": out / "fish_production.csv",
            "CL_FI_SPECIES_GROUPS.csv": out / "species.csv",
            "CL_FI_WATERAREA_GROUPS.csv": out / "water_areas.csv",
            "CL_FI_COUNTRY_GROUPS.csv": out / "countries.csv",
        },
    )
    extract(latest("Aquaculture"), {"Aquaculture_Value.csv": out / "aquaculture_value.csv"})
    (out / "fishstat.json").write_text(json.dumps({"updated_date": updated.isoformat()}))
