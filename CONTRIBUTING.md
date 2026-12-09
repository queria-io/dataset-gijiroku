# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

## ビルド

```bash
uv sync
scripts/build.sh
```

取得の間隔は 1 秒です。1 回のビルドで取得するのは、各議会の新しい方から 2 年分（`MINUTES_YEARS`）です。すべての年を取得するときは手元で `MINUTES_YEARS=0 scripts/build.sh` を実行します。途中で止まったときは、直近 2 年より前の取得済みの年を飛ばして続きから取得します。

取得するコードは取得元のシステムごとに分かれています。

| システム | コード | 出力 |
| --- | --- | --- |
| VOICES（世田谷区・杉並区） | `pipelines/voices.py` | `data/voices/<地方公共団体コード>/<年>.ndjson.gz` |
| kensakusystem.jp（目黒区・豊島区・葛飾区） | `pipelines/kensakusystem.py` | `data/kensakusystem/<地方公共団体コード>/<年>.ndjson.gz` |

dbt は、システムごとに raw（`raw_voices_speeches`・`raw_kensakusystem_speeches`）と stg（`stg_voices_speeches`・`stg_kensakusystem_speeches`）を持ち、mart の `minutes.meetings`・`minutes.speeches` で 1 つにします。システムを足すときは、取得するコードと raw・stg を足し、mart の `union all by name` に加えます。
