#Requires -Version 5.1
<#
.SYNOPSIS
    skills\<言語>\wizgreptoolforai を ZIP にして、docs\skills に置く。

.DESCRIPTION
    スキル（SKILL.md）を直したら、このスクリプトを実行して、配布用の ZIP を作り直す。
    ZIP の中は wizgreptoolforai/SKILL.md の形で、改行は LF、文字コードは BOM なしの UTF-8 にそろえる。
    更新日時を固定するので、内容が同じなら同じ ZIP になる。
    スキルの中のファイルは、すべてテキストとして扱う。
#>
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$name = 'wizgreptoolforai'
$root = Split-Path -Parent $PSScriptRoot
$outDir = Join-Path $root 'docs\skills'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$stamp = New-Object System.DateTimeOffset(2026, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
New-Item -ItemType Directory -Force $outDir | Out-Null

foreach ($lang in 'ja', 'en') {
    $skill = Join-Path $root "skills\$lang\$name"
    $skillFile = Join-Path $skill 'SKILL.md'

    # どの AI でも読み込めるように、共通の規則（agentskills.io）を確かめる。
    $text = [System.IO.File]::ReadAllText($skillFile, $utf8).Replace("`r`n", "`n")
    if ($text -notmatch '(?s)\A---\n(.*?)\n---\n') { throw "$skillFile : 先頭に --- で囲んだ設定がありません。" }
    $front = $Matches[1]
    if ($front -notmatch "(?m)^name: $name$") { throw "$skillFile : name がフォルダー名（$name）と違います。" }
    if ($front -notmatch '(?m)^description: (.+)$') { throw "$skillFile : description がありません。" }
    if ($Matches[1].Length -gt 1024) { throw "$skillFile : description が 1024 文字を超えています（$($Matches[1].Length) 文字）。" }
    if (($text -split "`n").Count -gt 500) { throw "$skillFile : 500 行を超えています。" }

    $zipPath = Join-Path $outDir "$name-skill-$lang.zip"
    if (Test-Path $zipPath) { Remove-Item $zipPath }
    $stream = [System.IO.File]::Open($zipPath, [System.IO.FileMode]::CreateNew)
    $zip = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($file in Get-ChildItem $skill -Recurse -File | Sort-Object FullName) {
            $relative = $file.FullName.Substring($skill.Length + 1).Replace('\', '/')
            $entry = $zip.CreateEntry("$name/$relative", [System.IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = $stamp
            $bytes = $utf8.GetBytes([System.IO.File]::ReadAllText($file.FullName, $utf8).Replace("`r`n", "`n"))
            $target = $entry.Open()
            try { $target.Write($bytes, 0, $bytes.Length) } finally { $target.Dispose() }
        }
    }
    finally {
        $zip.Dispose()
        $stream.Dispose()
    }
    Write-Host "$zipPath ($((Get-Item $zipPath).Length) bytes)"
}
