"""国連の世界人口推計（World Population Prospects 2024）の CSV を取得する。"""

import zipfile
from pathlib import Path

from shared.fetch import download

USER_AGENT = "dataset-un-population"
BASE = "https://population.un.org/wpp/assets/Excel%20Files/1_Indicator%20(Standard)"
FILES = [
    "WPP2024_Demographic_Indicators_Medium.csv.gz",
    "WPP2024_Demographic_Indicators_OtherVariants.csv.gz",
    "WPP2024_PopulationByAge5GroupSex_Medium.csv.gz",
]
# 2024 年版の公表後に国連が改定した国の値。改定した国の行だけが入っている
UPDATE = "WPP2024_CSV_files_update.zip"
UPDATED_FILES = [
    "WPP2024_Demographic_Indicators_Medium_Update.csv",
    "WPP2024_PopulationByAge5GroupSex_Medium_Update.csv",
]


def fetch_all(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    for name in FILES:
        download(f"{BASE}/CSV_FILES/{name}", out / name, user_agent=USER_AGENT)
    download(f"{BASE}/{UPDATE}", out / UPDATE, user_agent=USER_AGENT)
    with zipfile.ZipFile(out / UPDATE) as archive:
        for name in UPDATED_FILES:
            archive.extract(name, out)
