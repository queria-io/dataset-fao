"""zip を取得し、指定したファイルを取り出す。失敗したら例外で止め、公開中のバージョンを残す。"""

import logging
import shutil
import tempfile
import urllib.request
import zipfile
from datetime import date
from pathlib import Path

logger = logging.getLogger("pipelines")

USER_AGENT = "dataset-fao (+https://github.com/queria-io/dataset-fao)"


def open_url(url: str):
    return urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": USER_AGENT}), timeout=300)


def extract(url: str, members: dict[str, Path]) -> date:
    """members は {zip の中の名前: 書き出す先}。最後に更新されたファイルの日付を返す。"""
    with tempfile.TemporaryFile() as body:
        with open_url(url) as response:
            shutil.copyfileobj(response, body)
        with zipfile.ZipFile(body) as archive:
            for member, target in members.items():
                with archive.open(member) as source, target.open("wb") as out:
                    shutil.copyfileobj(source, out)
                logger.info(f"{target.name}: {target.stat().st_size} bytes")
            return max(date(*archive.getinfo(member).date_time[:3]) for member in members)
