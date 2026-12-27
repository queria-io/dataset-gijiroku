# 地方議会の会議録

地方議会の本会議・委員会の会議録を、SQL で検索できるテーブルにしたデータセットです。今は東京都の世田谷区・杉並区・目黒区・豊島区・葛飾区の区議会を収録しています。各議会が公開している会議録検索システムから取得しています。

| テーブル | 内容 |
| --- | --- |
| `minutes.meetings` | 1 行が会議の 1 日分の会議録。取得元のシステム・議会・会議・会議名・開会日・発言数・出典の URL |
| `minutes.speeches` | 1 行が 1 発言。取得元のシステム・議会・開会日・会議名・発言者と発言の本文・出典の URL |

- `meeting_id`（会議録 ID）で 2 つのテーブルを結合できます。ID は取得元のシステム名から始まり、システムが違えば重なりません
- `local_government_code`（地方公共団体コード）で議会を絞り込めます
- `source_system` は会議録を取得した会議録検索システムの種類です。`voices`（世田谷区・杉並区）と `kensakusystem`（目黒区・豊島区・葛飾区）があります
- `speech_order` が 0 の行は、出席者・議事日程などを載せた会議録の冒頭です
- 毎週、各議会の直近の分を取り直し、まだ無い会議録を追記します（世田谷区・杉並区は今年と昨年、目黒区・豊島区・葛飾区は直近 2 年）
- `speaker` は会議録の表記から空白だけを整えたものです。世田谷区は「石川ナオミ 議長」のように名前と役職を半角スペースでつなぎ、括弧の中の空白は除きます

## 収録内容

地方議会の本会議・委員会の会議録を、会議録（minutes.meetings）と発言（minutes.speeches）のテーブルにしたデータセットです。今は東京都の世田谷区・杉並区・目黒区・豊島区・葛飾区の区議会を収録しています。各議会が公開している会議録検索システムから取得しています。

発言ごとに議会・開会日・会議名・発言者と本文を持ち、会議録 ID で 2 つのテーブルを結合できます。地方公共団体コード（local_government_code）で議会を絞り込めます。source_system は、会議録を取得した会議録検索システムの種類（voices・kensakusystem）です。毎週、各議会の会議録検索システムから直近の分を取り直し、まだ無い会議録を追記します。

## 収録している議会

| 議会 | 地方公共団体コード | source_system | 取得元 |
| --- | --- | --- | --- |
| 世田谷区議会 | 131121 | `voices` | http://kugi.city.setagaya.tokyo.jp/voices/ |
| 杉並区議会 | 131156 | `voices` | https://suginami.gijiroku.com/voices/ |
| [目黒区議会](https://www.kensakusystem.jp/meguro/) | 131105 | `kensakusystem` | https://www.kensakusystem.jp/meguro/ |
| [豊島区議会](https://www.kensakusystem.jp/toshima/) | 131164 | `kensakusystem` | https://www.kensakusystem.jp/toshima/ |
| [葛飾区議会](https://www.kensakusystem.jp/katsushika/) | 131229 | `kensakusystem` | https://www.kensakusystem.jp/katsushika/ |

## 使い方

語を含む発言を新しい順に:

```sql
SELECT assembly, date, meeting_name, speaker, source_url
FROM council_minutes.minutes.speeches
WHERE speech LIKE '%待機児童%'
ORDER BY date DESC
LIMIT 20;
```

## 出典と利用条件

出典：各区議会の会議録検索システム（世田谷区・杉並区は VOICES、目黒区・豊島区・葛飾区は kensakusystem.jp）から取得・加工したものです。

会議録の利用条件は各議会に従います。発言の著作権は各発言者にあり、公開して行われた政治上の演説又は陳述（著作権法 40 条 1 項）などの権利制限規定に当たる場合は許諾なしで利用できます。許諾の要否は利用者が確認してください。

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
