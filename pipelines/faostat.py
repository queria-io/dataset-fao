"""FAOSTAT の一括ダウンロードから、DOMAINS に挙げた統計の全期間を取得する。"""

import json
import urllib.parse
from pathlib import Path

from pipelines.download import extract, open_url

CATALOG = "https://bulks-faostat.fao.org/production/datasets_E.json"

DOMAINS = {
    "QCL": "production",  # 作物と畜産物の生産
    "PP": "producer_prices",  # 生産者価格
    "TCL": "trade",  # 作物と畜産物の貿易
    "FO": "forestry",  # 林産物の生産と貿易
}


def run(out: Path) -> None:
    with open_url(CATALOG) as response:
        catalog = json.loads(response.read().decode("utf-8-sig"))
    domains = {row["DatasetCode"]: row for row in catalog["Datasets"]["Dataset"]}
    (out / "domains.json").write_text(json.dumps([domains[code] for code in DOMAINS]))
    for code, name in DOMAINS.items():
        url = domains[code]["FileLocation"]
        member = urllib.parse.unquote(url.rsplit("/", 1)[1]).removesuffix(".zip") + ".csv"
        extract(urllib.parse.quote(url, safe=":/%"), {member: out / f"{name}.csv"})
