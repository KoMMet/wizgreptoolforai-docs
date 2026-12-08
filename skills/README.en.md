# AI skills for wizgreptoolforai

[日本語](README.md)

These files teach an AI how to use `wizgreptoolforai` (WizGrep Tool for AI). With one installed, you only ask "find the document that mentions X", and the AI searches inside Excel, Word, PowerPoint and PDF files with this command.

There is a Japanese version (`ja`) and an English version (`en`) with the same content. Install one of them, in the language you speak to the AI.

| File | Content | When to use |
|---|---|---|
| `<language>/wizgreptoolforai/SKILL.md` | The skill | AIs that support skills (Claude, ChatGPT, Gemini, GitHub Copilot and others) |
| `<language>/agent-instructions.md` | A short version | Paste into the instruction file of an AI without skill support |

The skill is written in the format that Claude, ChatGPT (Codex), Gemini and GitHub Copilot all read ([Agent Skills](https://agentskills.io/)), so there is one file for all of them. Only the folder differs.

Download: [English (ZIP)](https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-en.zip), [Japanese (ZIP)](https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-ja.zip)

## Option 1: AI agents that run on your computer

Extract the ZIP and put the resulting `wizgreptoolforai` folder (with `SKILL.md` inside) into the folder for your AI.

| AI | Folder |
|---|---|
| Claude Code | `%USERPROFILE%\.claude\skills` |
| ChatGPT desktop app, Codex (CLI, IDE extension) | `%USERPROFILE%\.agents\skills` |
| Gemini (Antigravity CLI, app, IDE) | `%USERPROFILE%\.gemini\config\skills` |
| Gemini CLI | `%USERPROFILE%\.gemini\skills` |
| GitHub Copilot (Copilot CLI, VS Code, Visual Studio 2026 version 18.5 or later, JetBrains IDEs) | `%USERPROFILE%\.copilot\skills` |

In PowerShell, install it like this. Change `$dest` to the folder from the table above.

```powershell
$lang = 'en'                       # 'ja' for Japanese
$dest = "$HOME\.claude\skills"     # the folder from the table above
$zip = Join-Path $env:TEMP 'wizgreptoolforai-skill.zip'
Invoke-WebRequest "https://kommet.github.io/wizgreptoolforai-docs/skills/wizgreptoolforai-skill-$lang.zip" -OutFile $zip
New-Item -ItemType Directory -Force $dest | Out-Null
Expand-Archive $zip -DestinationPath $dest -Force
```

It is installed when `<folder>\wizgreptoolforai\SKILL.md` exists. Restart the AI to load it.

With GitHub CLI (2.90 or later), this command also installs it (`gh skill` is a preview feature). For `--agent`, give `claude-code`, `codex`, `gemini-cli`, `antigravity-cli`, `github-copilot` and so on. The Japanese version is `ja/wizgreptoolforai`.

```powershell
gh skill install KoMMet/wizgreptoolforai-docs en/wizgreptoolforai --agent claude-code --scope user
```

To use it in one project only, put it inside the project folder.

| Folder (inside the project) | Read by |
|---|---|
| `.agents\skills` | ChatGPT (Codex), Gemini (Antigravity, Gemini CLI), GitHub Copilot |
| `.claude\skills` | Claude Code, GitHub Copilot |
| `.github\skills` | GitHub Copilot |

## Option 2: AI apps and browser chats

Upload the ZIP as it is.

- Claude (claude.ai, desktop app): in Customize > Skills, choose "+" > "Create skill" > "Upload a skill" and select the ZIP. Code execution ("Code execution and file creation") must be enabled.
- ChatGPT: in the sidebar, choose Plugins > Plugin Directory > Skills > Add > Upload from your computer. Available on Business, Enterprise, Edu and similar plans.

The menu names are as of December 2026. If they have changed, see the help of each AI.

An AI that cannot run commands on your computer (a browser chat, for example) writes the command, and you run it and paste the output back.

## Option 3: AIs without skill support

- AIs that read an instruction file: paste the content of `agent-instructions.md` into that file: `AGENTS.md` (Codex, GitHub Copilot and others), `CLAUDE.md` (Claude Code), `GEMINI.md` (Gemini CLI) or `.github/copilot-instructions.md` (GitHub Copilot).
- Chat AIs (a GPT or project in ChatGPT, a Gem in Gemini, a project in Claude and so on): attach `SKILL.md` as a file, or paste its content into the instructions. If it does not fit, paste `agent-instructions.md` instead.

## Check that it works

Ask the AI something like "find the Excel file in this folder that mentions 'invoice'". If it runs `wizgreptoolforai --keyword ...`, the skill is working.

## Notes

- The skill only teaches how to use the tool. Install `wizgreptoolforai` itself as "WizGrep Tool for AI" from the Microsoft Store.
- The search results, which include parts of the file contents, are passed to the AI that ran the command. For details, see the privacy policy in the [guide](https://kommet.github.io/wizgreptoolforai-docs/?lang=en#privacy-policy).
