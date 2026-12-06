# language-learning

AI の音声会話（Gemini Live など）で英会話を練習するためのリポジトリです。

**アプリ版:** <https://claude.ai/artifact/4sN4DWn12sjLaV5dE7br5b>（タイマー、英文コピー、スタンプカード、フレーズ帳。中身は [`app/index.html`](app/index.html)）

## 軽い版（まずはこれだけ）

**毎日 3 分。やることは 3 つだけです。**

1. AI Studio の Live（スマホなら Gemini アプリの Live）を開き、下の英文を System instructions に貼る（2 回目からは、前回の設定がそのまま残っていれば不要です）
2. 今日あったことを英語で話す。間違いは気にしない
3. 「**wrap up**」と言い、直された 3 文を声に出して言い直す → 終わり

```text
You're my everyday English speaking partner (current level: B1).
How we'll practice:
- Talk at a natural speed and keep every response brief (2 to 3 short sentences max).
- Only ask one question per turn, and give me space if I pause mid-sentence to search for words.
- Stay in English unless I explicitly say "explain in Japanese".
- Hold all corrections while we're talking. Once I say "wrap up", pick only the 3 spots that sounded least natural, show how a native speaker would phrase each one with a one-line Japanese tip, and have me repeat all 3 out loud.
```

**ルールは 2 つだけ**
- 記録はしなくていい（会話の履歴に残ります）
- サボった日があっても、次の日にまた開けば OK

慣れてきたら、5 分 → 10 分 → 20 分と少しずつ伸ばします。物足りなくなったら、下の「ちゃんとやる版」から好きなものを 1 つずつ足してください。

---

## ちゃんとやる版（慣れてきたら）

元ネタ: [@Re7_AI の投稿](https://x.com/re7_ai/status/2129102757449879856)
（記事「从哑巴英语到雅思口语 7 分水平：Gemini 4 Live 每天 20 分钟的完整练法」）。
記事のやり方とプロンプトを、日本語話者向けに直してまとめています。

### 毎日 20 分の流れ

1. **ツールを開く**
   - スマホ: Gemini アプリの **Live**（音声会話）
   - PC: Google AI Studio の Live 画面（記事に載っていた URL: <https://aistudio.google.com/live?model=gemini-4-live>）
     - モデル名や URL は変わることがあります。開けないときは AI Studio のトップから Live を探してください。
2. **最初にルールを決める** — 軽い版と同じ英文（[`prompts/01-daily-partner.md`](prompts/01-daily-partner.md)）を貼ります。
3. **20 分のメニューで練習する** — [`routine.md`](routine.md)
4. **終わったら文字で振り返る** — 同じ会話を文字入力に切り替えて [`prompts/04-recap.md`](prompts/04-recap.md) を送り、結果を今日のログに貼ります。

```bash
./scripts/new-log.sh        # logs/YYYY-MM-DD.md を作る
```

### 中身

| パス | 内容 |
| --- | --- |
| [`routine.md`](routine.md) | 毎日 20 分のメニュー、週のメニュー、カメラや画面共有を使った練習 |
| [`prompts/`](prompts/) | そのまま貼れるプロンプト集（英語の本文に日本語の解説つき） |
| [`scenarios.md`](scenarios.md) | ロールプレイで使える場面のリスト |
| [`phrasebook.md`](phrasebook.md) | 言い直された表現を貯めるノート（間違いノート） |
| [`logs/`](logs/) | 毎日の振り返りログ（テンプレートは `logs/_template.md`） |
| [`scripts/new-log.sh`](scripts/new-log.sh) | 今日のログファイルを作るスクリプト |

### プロンプト一覧

| # | ファイル | いつ使う |
| --- | --- | --- |
| 1 | [`01-daily-partner.md`](prompts/01-daily-partner.md) | 毎回最初に。話し相手のルールを決める（軽い版と同じ） |
| 2 | [`02-roleplay.md`](prompts/02-roleplay.md) | 中盤の 12 分。場面を決めてロールプレイ |
| 3 | [`03-diagnose.md`](prompts/03-diagnose.md) | 話せるけど「直訳っぽい」と感じたとき |
| 4 | [`04-recap.md`](prompts/04-recap.md) | 音声のあと、文字で振り返るとき |
| 5 | [`05-ielts-mock.md`](prompts/05-ielts-mock.md) | IELTS スピーキングや英語面接の模擬練習 |

### 続けるためのコツ（記事より）

- **雑談だけにしない。** 「Let's talk English」だけで始めると、AI はこちらのレベルに合わせて簡単な言葉で返すだけになり、既に言える表現しか使わなくなります。
- **その場で毎回直させない。** 一文ごとに文法を指摘されると話が止まります。直すのは最後に **3 つだけ**にします。
- **言い直されたら、すぐ声に出して言い直す。** 聞くだけでは身につきません。
- **1 日 20 分が目安。** 長くやると疲れて続かず、短すぎると効果が出にくいです（ただし、最初は 3 分でも OK です）。
