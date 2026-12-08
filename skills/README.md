# wizgreptoolforai の AI 用スキル

[English](README.en.md)

AI に `wizgreptoolforai`（WizGrep Tool for AI）の使い方を教えるファイルです。入れておくと、「〇〇と書いてある資料を探して」と頼むだけで、AI がこのコマンドで Excel・Word・PowerPoint・PDF の中身を検索します。

日本語版（`ja`）と英語版（`en`）があります。内容は同じです。AI に話しかける言語に合わせて、どちらか一方を入れてください。

| ファイル | 内容 | 使う場面 |
|---|---|---|
| `<言語>/wizgreptoolforai/SKILL.md` | スキル本体 | スキルに対応した AI（Claude、ChatGPT、Gemini、GitHub Copilot など） |
| `<言語>/agent-instructions.md` | 短い版 | スキルに対応していない AI の指示ファイルに貼る |

スキルは、Claude、ChatGPT（Codex）、Gemini、GitHub Copilot が共通で読める形式（[Agent Skills](https://agentskills.io/)）で書いてあります。そのため、AI ごとにファイルを分けていません。違うのは置き場所だけです。

ダウンロード: [日本語版（ZIP）](https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-ja.zip)、[英語版（ZIP）](https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-en.zip)

## 入れ方 1: パソコンで動く AI エージェント

ZIP を展開してできるフォルダー `wizgreptoolforai`（中に `SKILL.md`）を、AI ごとの置き場所に置きます。

| AI | 置き場所 |
|---|---|
| Claude Code | `%USERPROFILE%\.claude\skills` |
| ChatGPT デスクトップアプリ、Codex（CLI、IDE 拡張） | `%USERPROFILE%\.agents\skills` |
| Gemini（Antigravity の CLI、アプリ、IDE） | `%USERPROFILE%\.gemini\config\skills` |
| Gemini CLI | `%USERPROFILE%\.gemini\skills` |
| GitHub Copilot（Copilot CLI、VS Code、Visual Studio 2026 の 18.5 以降、JetBrains の IDE） | `%USERPROFILE%\.copilot\skills` |

PowerShell では、次のように入れます。`$dest` を、上の表の置き場所に変えてください。

```powershell
$lang = 'ja'                       # 英語版は 'en'
$dest = "$HOME\.claude\skills"     # 上の表の置き場所
$zip = Join-Path $env:TEMP 'wizgreptoolforai-skill.zip'
Invoke-WebRequest "https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-$lang.zip" -OutFile $zip
New-Item -ItemType Directory -Force $dest | Out-Null
Expand-Archive $zip -DestinationPath $dest -Force
```

`<置き場所>\wizgreptoolforai\SKILL.md` ができていれば完了です。AI を起動し直すと読み込まれます。

GitHub CLI（2.90 以降）があるときは、次のコマンドでも入れられます（`gh skill` はプレビュー版の機能です）。`--agent` には、`claude-code`、`codex`、`gemini-cli`、`antigravity-cli`、`github-copilot` などを指定します。英語版は `en/wizgreptoolforai` です。

```powershell
gh skill install KoMMet/wizgreptoolforai-docs ja/wizgreptoolforai --agent claude-code --scope user
```

1 つのプロジェクトだけで使うときは、そのプロジェクトのフォルダーの中に置きます。

| 置き場所（プロジェクトの中） | 読む AI |
|---|---|
| `.agents\skills` | ChatGPT（Codex）、Gemini（Antigravity、Gemini CLI）、GitHub Copilot |
| `.claude\skills` | Claude Code、GitHub Copilot |
| `.github\skills` | GitHub Copilot |

## 入れ方 2: アプリやブラウザーの AI

ZIP をそのままアップロードします。

- Claude（claude.ai、デスクトップアプリ）: Customize > Skills で「+」>「Create skill」>「Upload a skill」を選び、ZIP を指定します。コード実行の機能（Code execution and file creation）を有効にしておく必要があります。
- ChatGPT: サイドバーの Plugins > Plugin Directory > Skills > Add > Upload from your computer を選びます。Business、Enterprise、Edu などのプランで使えます。

メニューの名前は 2026 年 12 月時点のものです。変わっていたら、それぞれの AI のヘルプを見てください。

パソコンのコマンドを実行できない AI（ブラウザーのチャットなど）では、AI が実行するコマンドを書き、利用者がそれを実行して、出力を貼り付ける形になります。

## 入れ方 3: スキルに対応していない AI

- 指示ファイルを読む AI: `agent-instructions.md` の内容を、その AI の指示ファイルに貼ります。指示ファイルは、`AGENTS.md`（Codex、GitHub Copilot など）、`CLAUDE.md`（Claude Code）、`GEMINI.md`（Gemini CLI）、`.github/copilot-instructions.md`（GitHub Copilot）です。
- チャットの AI（ChatGPT の GPT やプロジェクト、Gemini の Gem、Claude のプロジェクトなど）: `SKILL.md` をファイルとして添付するか、内容を指示の欄に貼ります。指示の欄に入りきらないときは、`agent-instructions.md` を貼ります。

## 確かめる

AI に「このフォルダーで『見積』と書いてある Excel を探して」のように頼みます。AI が `wizgreptoolforai --keyword ...` を実行すれば、スキルが働いています。

## 注意

- スキルは使い方を教えるだけです。`wizgreptoolforai` 本体は、Microsoft Store で「WizGrep Tool for AI」を入れてください。
- 検索結果（ファイルの内容の一部を含みます）は、コマンドを実行した AI に渡ります。詳しくは、[説明ページ](https://kommet.github.io/wizgreptoolforai-docs/#privacy-policy)のプライバシーポリシーを見てください。
