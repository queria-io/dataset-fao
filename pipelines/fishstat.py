"""FishStat の国の一覧を取得する。FAOSTAT の一括ダウンロードには ISO の国コードが無いので、M49 コードで対応させる。

バージョンを固定する。新しい国が増えて対応が欠けると tests/country_codes.sql が止めるので、そのときに URL を新しいバージョンに変える。
"""

from pathlib import Path

from pipelines.download import extract

URL = "https://www.fao.org/fishery/static/Data/Capture_2026.1.0.zip"


def run(out: Path) -> None:
    extract(URL, "CL_FI_COUNTRY_GROUPS.csv", out / "countries.csv")
