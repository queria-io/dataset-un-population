# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

```bash
git clone https://github.com/queria-io/dataset-shared.git shared  # 更新は git -C shared pull
uv sync
scripts/build.sh   # fdl checkout → python main.py → fdl commit
```

国連が配る CSV を 3 つ取得します（合わせて約 120MB）。定期実行はしません。新しい版が出たら、`pipelines/un_population.py` と `models/prospects/raw/` のファイル名、説明の版の年を直します。
