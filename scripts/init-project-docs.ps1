[CmdletBinding()]
param(
    [string]$Target = '.',

    [ValidatePattern('\S')]
    [string]$Summary
)

$ErrorActionPreference = 'Stop'
$directory = Get-Item -LiteralPath $Target
if ($directory -isnot [IO.DirectoryInfo]) {
    throw 'Target must be an existing filesystem directory.'
}
if ($Summary -match '[\r\n]') {
    throw 'Summary must be a single line.'
}

$root = 'https://github.com/bojuewang/engineering-dictionary/blob/main'
$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
$header = @"
**Email:** bojue.math@gmail.com\
**Version:** 1.0.0\
**Last Updated:** $stamp
"@
$documents = [ordered]@{
    'README.md' = @"
# $($directory.Name)

$Summary

``````mermaid
flowchart LR
    human["README.md"] --> guidance["AGENTS.md"]
    guidance --> context["README__agents.md"]
``````

[Project instructions](AGENTS.md) | [Agent context](README__agents.md)
"@
    'AGENTS.md' = @"
# Project instructions

Read [README__agents.md](README__agents.md) for project context before working here.

- When creating or renaming files or directories, consult the [file naming protocol]($root/protocols/file-naming.md) or [directory naming protocol]($root/protocols/directory-naming.md) as applicable.
- When creating or updating Markdown documents, follow the [document layout]($root/SPECIFICATION.md#document-layout) and [document revision rules]($root/protocols/versioning.md#document-revision-version).
- Prefer the corresponding files in the local Engineering Dictionary checkout at ```$env:USERPROFILE\engineering-dictionary`` when available.
"@
    'README__agents.md' = @'
# Project context for agents

Read [README.md](README.md) for the project purpose and [AGENTS.md](AGENTS.md) for working instructions.
'@
}

$existing = @(Get-ChildItem -LiteralPath $directory.FullName -Force)
foreach ($name in $documents.Keys) {
    foreach ($item in $existing) {
        if ($item.Name -ieq $name -and ($item.Name -cne $name -or $item.PSIsContainer)) {
            throw "Existing path conflicts with $name`: $($item.FullName)"
        }
    }
}

$utf8 = [Text.UTF8Encoding]::new($false, $true)
$changes = [ordered]@{}
$headerPattern = '\A\*\*Email:\*\* [^\n]*\n\*\*Version:\*\* (0|[1-9][0-9]*)\.([0-9])\.([0-9])\\?\n\*\*Last Updated:\*\* [^\n]*\n(?:\n)?'
foreach ($name in $documents.Keys) {
    $path = Join-Path $directory.FullName $name
    $template = $documents[$name] -replace '\r\n', "`n"
    $item = $existing | Where-Object Name -CEQ $name
    if (!$item) {
        if ($name -eq 'README.md' -and !$Summary) {
            throw 'Supply -Summary when README.md needs to be created.'
        }
        $changes[$name] = "$header`n`n$template`n" -replace '\r\n', "`n"
        continue
    }
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Use a regular file for $name`: $path"
    }

    $original = $utf8.GetString([IO.File]::ReadAllBytes($path))
    $body = $original.TrimStart([char]0xFEFF) -replace '\r\n', "`n"
    $metadata = [regex]::Match($body, $headerPattern)
    if (!$metadata.Success -and $body -match '\A\s*\*\*(Email|Version|Last Updated):\*\*') {
        throw "Review the existing metadata in $name before running this script."
    }
    $body = $body.Substring($metadata.Length)
    $section = switch ($name) {
        'README.md' { $template.Substring($template.IndexOf('```mermaid')) }
        default { $template.Substring($template.IndexOf("`n`n") + 2) }
    }
    if (!$body.Contains($section)) {
        $body = $body.TrimEnd("`r", "`n") + "`n`n## Engineering Dictionary`n`n$section`n"
        $body = $body.TrimStart("`r", "`n")
    }
    if ($metadata.Success -and $original -ceq ($metadata.Value + $body) -and
        $metadata.Value.StartsWith('**Email:** bojue.math@gmail.com\' + "`n", [StringComparison]::Ordinal)) {
        Write-Output "Kept $name"
        continue
    }

    $version = '1.0.0'
    if ($metadata.Success) {
        $major = [bigint]::Parse($metadata.Groups[1].Value)
        $minor = [int]$metadata.Groups[2].Value
        $patch = [int]$metadata.Groups[3].Value + 1
        if ($patch -eq 10) {
            $patch = 0
            $minor++
        }
        if ($minor -eq 10) {
            $minor = 0
            $major = [bigint]::Add($major, [bigint]::One)
        }
        $version = "$major.$minor.$patch"
    }
    $updatedHeader = $header.Replace('**Version:** 1.0.0', "**Version:** $version")
    $changes[$name] = ("$updatedHeader`n`n$body" -replace '\r\n', "`n")
}

foreach ($name in $changes.Keys) {
    $path = Join-Path $directory.FullName $name
    $bytes = $utf8.GetBytes($changes[$name])
    if ($name -cin $existing.Name) {
        $tempPath = Join-Path $directory.FullName ([guid]::NewGuid().ToString('N') + '.tmp')
        try {
            [IO.File]::WriteAllBytes($tempPath, $bytes)
            [IO.File]::Replace($tempPath, $path, [NullString]::Value)
        }
        finally {
            [IO.File]::Delete($tempPath)
        }
        Write-Output "Updated $name"
        continue
    }
    $stream = [IO.File]::Open($path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    try {
        $stream.Write($bytes, 0, $bytes.Length)
    }
    finally {
        $stream.Dispose()
    }
    Write-Output "Created $name"
}
