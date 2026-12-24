"""国連の世界人口推計（World Population Prospects 2024）の CSV を取得する。"""

from pathlib import Path

from shared.fetch import download

USER_AGENT = "dataset-un-population"
BASE = "https://population.un.org/wpp/assets/Excel%20Files/1_Indicator%20(Standard)/CSV_FILES"
FILES = [
    "WPP2024_Demographic_Indicators_Medium.csv.gz",
    "WPP2024_Demographic_Indicators_OtherVariants.csv.gz",
    "WPP2024_PopulationByAge5GroupSex_Medium.csv.gz",
]


def fetch_all(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    for name in FILES:
        download(f"{BASE}/{name}", out / name, user_agent=USER_AGENT)
