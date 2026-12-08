## Searching inside documents (wizgreptoolforai)

To find text inside Excel, Word, PowerPoint and PDF files, use `wizgreptoolforai` (Windows; grep and ripgrep cannot read these files).

- Basic form: `wizgreptoolforai --keyword 'word' --folder 'C:\Docs' --max-results 50 --lang en`. Subfolders are searched too.
- Always add `--max-results` (one file can give tens of thousands of results; do not cut with `| head`). When the cap is reached, check with `--output files` (only the matching files), then narrow with `--folder`, `--type excel` and the like.
- Keywords match as substrings and case is ignored. Matching is per line (per cell in Excel). Repeat `--keyword` for more keywords (AND by default; `--condition or` for OR).
- The output is one tab-separated line per result (file path, file name, location, content). Split on the first 3 tabs. Paths are relative to `--folder`.
- Exit codes: 0 = found, 1 = not found (not an error), 2 = invalid arguments, 3 = not found and some files could not be read.
- `Could not read: <path>` on standard error is a file that was not searched. Tell the user, even when the exit code is 0.
- If non-ASCII text is garbled, add `--encoding utf-8`. In Git Bash, put `MSYS_NO_PATHCONV=1` before the command when a keyword starts with `/`.
- Before using regular expressions, Excel formula search, extra extensions and so on, read `wizgreptoolforai --help --lang en`.
