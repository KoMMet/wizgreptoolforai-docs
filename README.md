# WizGrep Tool for AI の説明ページと AI 用スキル

WizGrep Tool for AI（コマンド `wizgreptoolforai`）の、公開用の説明と AI 用スキルを置くリポジトリです。

WizGrep Tool for AI は、Excel・Word・PowerPoint・PDF・テキストファイルの中身をフォルダーごと検索する、AI エージェント向けの Windows 用コマンドラインツールです（Microsoft Store のアプリ）。

- 説明ページ（使い方とプライバシーポリシー。日本語 / 英語）: <https://kommet.github.io/wizgreptoolforai-docs/>
- AI 用スキル（Claude、ChatGPT、Gemini、GitHub Copilot など。日本語 / 英語）: [skills/README.md](skills/README.md)

## リポジトリの構成

| 場所 | 内容 |
|---|---|
| `docs/index.html` | 説明ページ。GitHub Pages（`main` ブランチの `/docs`）で公開する |
| `docs/skills/*.zip` | スキルの配布用 ZIP（説明ページからダウンロードする） |
| `skills/` | スキルの本体と、AI ごとの入れ方 |
| `tools/make-skill-zips.ps1` | `skills/` から配布用 ZIP を作り直す |

## 直すとき

- `docs/index.html` は、同じ `section` の中に日本語（`class="l-ja"`）と英語（`class="l-en"`）を並べて持ちます。両方の言語を直します。
- スキルは、日本語版（`skills/ja`）と英語版（`skills/en`）を同じ内容にそろえます。`SKILL.md` を直したら、次を実行して ZIP を作り直します。

  ```powershell
  pwsh tools\make-skill-zips.ps1
  ```

- ツールの設定、出力、終了コードが変わったら、説明ページとスキルの両方を直します。

---

## English

This repository hosts the public guide and the AI skills for WizGrep Tool for AI (the `wizgreptoolforai` command), a Windows command-line tool for AI agents that searches inside Excel, Word, PowerPoint, PDF and text files across a folder tree (a Microsoft Store app).

- Guide (how to use it, and the privacy policy; Japanese / English): <https://kommet.github.io/wizgreptoolforai-docs/?lang=en>
- Skills for AI (Claude, ChatGPT, Gemini, GitHub Copilot and others; Japanese / English): [skills/README.en.md](skills/README.en.md)
