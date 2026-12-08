---
name: wizgreptoolforai
description: Search inside Excel, Word, PowerPoint, PDF and text files across a folder tree on Windows with the wizgreptoolforai command (WizGrep Tool for AI). Use it when the user asks which documents, sheets, cells, slides or pages contain a word, phrase, number, formula or regular expression (for example, to find the spreadsheet that mentions a customer, or to search a shared folder for a contract clause), when grep or ripgrep cannot read the files (.xlsx .xls .docx .doc .pptx .ppt .pdf), or to read an Office or PDF document as text.
compatibility: Windows 10 / 11. Requires the Microsoft Store app "WizGrep Tool for AI" (the wizgreptoolforai command).
metadata:
  version: "1.0.0"
  language: en
---

# Searching inside documents with wizgreptoolforai

`wizgreptoolforai` is a Windows command that reads the Excel, Word, PowerPoint, PDF and text files in a folder and returns every line that contains the keywords, one result per line (the Microsoft Store app "WizGrep Tool for AI"). It only reads the files it searches; it never changes them.

grep and ripgrep cannot read Office or PDF files. Use this command before opening documents one by one or writing an extraction script. For plain text such as source code, your usual search tool is faster.

## Check first

    wizgreptoolforai --version

- If it prints something like `wizgreptoolforai 1.0.0`, it is ready.
- If the command is not found, the app is not installed. Tell the user to install "WizGrep Tool for AI" from the Microsoft Store. Do not try to install it yourself. Right after installation, reopen the terminal.
- If you cannot run commands on the user's computer (a chat-only AI), follow "When you cannot run commands" at the end.

## Basic form

    wizgreptoolforai --keyword 'invoice' --folder 'C:\Docs' --max-results 50 --lang en

- Always add `--max-results`. A single file can give tens of thousands of results, and without a cap the output is huge. "When there are many results" says what to do when the cap is reached.
- Always add `--lang en`. The column header, the location labels and the messages then have the English forms shown here (without it, they may be Japanese, depending on the Windows language).
- Only `--keyword` is required. Without `--folder`, the current folder is searched. Subfolders are always searched. `--folder` cannot take a file.
- By default it searches Excel (.xlsx .xlsm .xls), Word (.docx .docm .doc), PowerPoint (.pptx .pptm .ppt), PDF and .txt. Other extensions are not searched ("Common forms" shows how to add them).
- A keyword matches anywhere in a line (substring match: `line` also matches `outline`). Case is ignored (add `--case-sensitive` to match case).

## Exit codes

| Code | Meaning | What to do |
|---|---|---|
| 0 | Found | Read standard output. Also check standard error for files that could not be read |
| 1 | Not found (everything was searched) | Not an error. Answer "not found". Try other words or another scope if needed |
| 2 | Invalid arguments or settings, or another error (nothing was searched) | Fix it as standard error says |
| 3 | Not found, but something could not be searched | Tell the user which files could not be read |
| 130 | Interrupted | |

Do not treat every non-zero code as a failure. 1 is a normal answer: no match.

## Reading the output

Standard output is tab-separated. The first line is the column header; then one line per result (`<TAB>` is a tab).

    File path (relative to C:\Docs)<TAB>File name<TAB>Location<TAB>Content
    sub\quote.xlsx<TAB>quote.xlsx<TAB>[Sheet1] B3<TAB>Tokyo<TAB>1,200<TAB>Osaka

- Split on the first 3 tabs to get 4 columns. Tabs inside the 4th column (content) separate the cells of an Excel row. No column contains a line break, so the number of results is the number of lines minus the header (a line that matches several times is one result). Lines end with CRLF (in bash, strip the trailing `\r`).
- The first column is relative to `--folder`. The header names that folder. Add `--path absolute` for full paths.
- Location examples: text "Line 12", Word "Paragraph 3", PDF "[Page2] Line 12", Excel "[SheetName] B3", PowerPoint "[Slide2] Title 1". Outside the body text: "[SheetName] B3 Comment", "[Slide2] Note", "[Page1] Hyperlink1", "[Object] Footnote1", "[Object] Document Properties1". In PowerPoint, the text after `[Slide2]` is the name of the shape as stored in the file ("Title 1", "タイトル 1" and so on; it differs from file to file).
- In Excel, one sheet row is one result. The content is the non-empty cells of that row, from the left (empty cells are left out, so the Nth field is not always the Nth column). The location is the leftmost matching cell of the row (with several keywords, the leftmost cell that matches any of them). Other matching cells in the same row do not give more results. To learn the cell of each keyword, search for one keyword at a time. A line break inside a cell is shown as `↵`.
- The header line is written even when nothing matches.

Standard error carries the following lines. They are not results, but use them when you report to the user. Paths are written as on standard output.

- `Could not read: <path>`: a file that is damaged, password-protected, in use by another program, and so on. It was not searched. A final line "N file(s) could not be read ..." follows. The reason is logged to `%TEMP%\WizGrep.log` (technical details). Tell the user the paths first.
- `Could not open folder: <path>`: for example, access denied. Nothing inside it was searched.
- `0 matches in N file(s) searched (types: ...)`: N is the number of target files, including those that could not be read. When N is 0, the folder or the file types are wrong.
- `The output reached the --max-results limit (50), so the search was stopped. ...`: there are more results (the exit code is 0).
- `Warning: ...`: the search goes on. Read it, and fix the arguments if needed.

## When there are many results

When the cap is reached, you see only the results of the files searched first. One file may have used up the whole cap. Narrow down like this.

1. See which files match: `--output files` (only the paths of matching files, one per line, no header; `--max-results` then counts files).
2. Narrow the scope: point `--folder` at a subfolder, limit the types (`--type excel`), exclude folders (`--exclude-folder`), or add a `--keyword` (AND).
3. Make the word strict: with `--regex`, write `\bword\b` for a whole word (this leaves out `line1` and the like, where a letter or digit follows) and `^word$` for a whole Excel cell.
4. When you need everything, drop `--max-results`, write to a file with `--output-file`, and summarize that file with a script (group by the first column, for example). Do not read the raw output.

Do not cut with `| head` or `Select-Object -First`: the search keeps running after they exit.

## Common forms

Add `--max-results 50 --lang en` to each of these (left out here).

    # Lines with both (the default is and; in Excel, both anywhere in the same row)
    wizgreptoolforai --keyword Tokyo --keyword sales --folder 'C:\Docs'

    # Lines with either (also the way to cover spelling variants)
    wizgreptoolforai --keyword color --keyword colour --condition or

    # Regular expression (.NET syntax; matched per line, per cell in Excel; case is ignored)
    wizgreptoolforai --keyword '\b\d{3}-\d{4}\b' --regex

    # Limit the file types (excel, word, powerpoint, pdf, text; comma-separated)
    wizgreptoolforai --keyword contract --type word,pdf

    # Search Excel formulas (formula cells are matched and shown as formulas, other cells as values)
    wizgreptoolforai --keyword 'VLOOKUP\(' --regex --type excel --excel-target formula

    # Also search .md and .csv (text means .txt only)
    wizgreptoolforai --keyword TODO --type text --custom-extension md,csv

    # Exclude folders (a bare name is excluded at any depth)
    wizgreptoolforai --keyword invoice --exclude-folder old,backup

    # Write the results to a file (nothing goes to standard output; the header is included; UTF-8 with BOM; an existing file is overwritten)
    wizgreptoolforai --keyword invoice --folder 'C:\Docs' --output-file 'C:\Work\result.tsv'

Use the .tsv extension for the output file. A .txt file or the like inside the searched folder is rejected, because it would be searched itself.

### Reading one whole document

`--folder` cannot take a file. Copy the document alone into a temporary folder and search it with a regular expression that matches every line. Do not add a cap (for a long document, write it with `--output-file` and read that). `--index off` keeps no cache for the temporary folder. Delete the temporary folder afterwards.

    wizgreptoolforai --keyword . --regex --folder 'C:\Work\one' --index off --lang en

Every non-empty line (a paragraph, an Excel row) comes out as one result with its location. To look at one slide, page or sheet, filter by the start of the location (`[Slide2]`, `[Page3]`, `[SheetName]`). The order is not always the reading order: text outside the body (document properties, hyperlinks, shapes, headers and footers, footnotes, comments, slide masters and so on) comes together before or after the body text. A table gives one result per cell (a paragraph in Word, "Table/Chart" in PowerPoint; empty cells are left out).

## When nothing or too little is found, check these

- Matching is line by line (lines for text and PDF, paragraphs for Word and PowerPoint, cells for Excel). A phrase broken across lines is not found. When a phrase gives no or few results, split it into short words, give several `--keyword`, and compare. In a PDF, a line that fills the width of its column is joined with the next one, so one result can be a long paragraph.
- Full-width and half-width characters, and hiragana and katakana, are different characters (`ＡＢＣ` is not `ABC`). Cover variants with `--condition or` or a regular expression.
- Excel cells are matched by the text Excel shows (`1,234`, `50%`) and also by the value without the format (`1234`, `0.5`). Formulas themselves are searched only with `--excel-target formula`.
- By default only Excel, Word, PowerPoint, PDF and .txt are searched. Add .md, .csv, .json, source code and the like with `--custom-extension`.
- Besides the body text, it searches comments, notes, headers and footers, shapes and text boxes, speaker notes, text in charts and SmartArt, hyperlinks, alternative text, document properties, and PDF annotations and bookmarks.
- Text inside images, and image-only (scanned) PDFs, cannot be searched.
- A text file that starts with binary data (a NUL byte), and a file with no text, are skipped without a note. To list the files that text could be read from, run `--keyword . --regex --output files` (compare it with the folder listing to see which files were not read).
- Up to 5 keywords.
- In Git Bash, a word that starts with `/` finds nothing (see "Writing the arguments" below).

## Writing the arguments

- `--name value` or `--name=value`. An on/off setting without a value means on (`--regex` is `--regex on`). Its values are on and off (not true / false).
- Repeat `--keyword` for more keywords. A comma does not separate keywords: the whole value becomes one keyword.
- Quote with `'...'` in PowerShell and bash, and with `"..."` in cmd. In cmd and Windows PowerShell 5.1, never end a `"`-quoted value with `\` (`"C:\Docs"`, not `"C:\Docs\"`).
- In Git Bash, a value that starts with `/` (such as `--keyword '/api'`) is rewritten into a Windows path, and nothing is found. Quoting does not prevent it, and there is no warning. Put `MSYS_NO_PATHCONV=1` before the command. Then write `--folder` as a Windows path such as `'C:\Docs'`.
- grep options (`-i`, `-r`, `-l`, `--include`, ...) do not work. The error (exit code 2) names the setting to use instead.

## When text is garbled

- If Japanese or other non-ASCII text in the output is garbled, run again with `--encoding utf-8`. If that does not help, try `--encoding console`.
- `--output-file` always works (it is always UTF-8 with BOM). Read the file it writes.

## Time

- The first search reads every file, so it can take minutes in a folder with many files. Do not stop it; wait with a long timeout. Results are written as they are found.
- Later searches re-read only changed files, thanks to the index (a cache of the extracted text under `%LocalAppData%`). Add `--index off` only when no cache should be kept.

## Answering the user

- When found: give the file path (the base folder joined with the relative path), the location and the content. When the cap stopped the search, say that there are more.
- When not found: say which folder and file types were searched and which words you tried. Files of other types (.md, .csv and so on) were not searched.
- Always report files that could not be read and folders that could not be opened, even when the exit code is 0. They were not searched. The N in "N file(s) searched" includes the files that could not be read.

## When you cannot run commands

If you cannot run commands on the user's computer, work like this.

1. Write one command the user can paste and run as it is, for their terminal (PowerShell or cmd). Add `--max-results 100 --lang en`.
2. Ask them to paste the output, including the standard error lines. If it is long, have them write it with `--output-file` and give you the file.
3. Read the pasted output by the rules in this document, and answer.

## Full reference

Every setting and the detailed rules are in `wizgreptoolforai --help --lang en`. Read it before using a setting that is not described here, or when an error is unclear.
