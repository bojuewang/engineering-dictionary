[CmdletBinding()]
param(
    [string]$Target = '.',

    [ValidatePattern('\S')]
    [string]$Summary,

    [ValidateScript({ $_.IsAbsoluteUri -and $_.Scheme -in 'https', 'http' -and
        !$_.UserInfo -and !$_.Query -and !$_.Fragment })]
    [uri]$DictionaryBaseUri,

    [ValidateScript({ $_.IsAbsoluteUri -and $_.Scheme -in 'https', 'http' -and
        !$_.UserInfo -and !$_.Query -and !$_.Fragment })]
    [uri]$PreviousDictionaryBaseUri,

    [ValidatePattern('^[^\s@\\]+@[^\s@\\]+$')]
    [string]$Email
)

$ErrorActionPreference = 'Stop'
if (!$PSBoundParameters.ContainsKey('DictionaryBaseUri') -or !$PSBoundParameters.ContainsKey('Email')) {
    $defaults = Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot 'project-docs-defaults.psd1')
    if (!$PSBoundParameters.ContainsKey('DictionaryBaseUri')) {
        $DictionaryBaseUri = $defaults.DictionaryBaseUri
    }
    if (!$PSBoundParameters.ContainsKey('Email')) {
        $Email = $defaults.Email
    }
}
$directory = Get-Item -LiteralPath $Target
if ($directory -isnot [IO.DirectoryInfo]) {
    throw 'Target must be an existing filesystem directory.'
}
if ($Summary -match '[\r\n]') {
    throw 'Summary must be a single line.'
}

$dictionaryRoot = $DictionaryBaseUri.AbsoluteUri.TrimEnd('/')
$initialVersion = '1.0.0'
$emailLine = '**Email:** ' + $Email + '\'
$legacyCheckoutRule = '- Prefer the corresponding files in the local Engineering Dictionary checkout at `$env:USERPROFILE\\engineering-dictionary` when available.'
$localCheckoutRule = '- Prefer the corresponding files in a local Engineering Dictionary checkout when available.'
$externalGuide = "[Engineering Dictionary external project guide]($dictionaryRoot/INTEGRATION.md#%E5%A4%96%E9%83%A8%E9%A1%B9%E7%9B%AE%E4%BD%BF%E7%94%A8)"
$legacyGuide = $externalGuide.Replace('/INTEGRATION.md#', '/README__agents.md#')
$workflowRule = "- For Engineering Dictionary tasks, read this project's applicable instructions and follow the $externalGuide. Confirm the target checkout and acceptance criteria, perform the authorized changes here, and report the checks run and their results."
$markdownRule = "- When creating or updating Markdown, follow the [Chinese writing and terminology rules]($dictionaryRoot/docs/specification.md#%E4%B8%AD%E6%96%87%E5%86%99%E4%BD%9C%E4%B8%8E%E6%9C%AF%E8%AF%AD%E6%A0%BC%E5%BC%8F) for Chinese prose and the [formula display rules]($dictionaryRoot/docs/specification.md#display) for formulas."
$revisionDate = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss', [Globalization.CultureInfo]::InvariantCulture)
$dateField = 'Last updated'
function New-DocumentHeader([string]$Version, [string]$Date = $revisionDate) {
    "$emailLine`n**Version:** $Version\`n**${dateField}:** $Date"
}
$readmeName = 'README.md'
$agentsName = 'AGENTS.md'
$documents = [ordered]@{
    $readmeName = @"
# $($directory.Name)

$Summary

``````mermaid
flowchart LR
    overview["README.md"] --> guidance["AGENTS.md"]
    overview --> integration["INTEGRATION.md"]
``````

[Project instructions](AGENTS.md) | [External integration](INTEGRATION.md)
"@
    $agentsName = @"
# Project instructions

- Use this file and the applicable scoped instructions when working in this repository.
- Consult this repository's [integration contract](INTEGRATION.md) when the task concerns integration.
- Before using, importing, referencing, or integrating resources from another repository, locate and read that repository's INTEGRATION.md. If the contract is missing or inaccessible, report the limitation before proceeding with integration.

- When creating or renaming files or directories, consult the [file naming protocol]($dictionaryRoot/protocols/file-naming.md) or [directory naming protocol]($dictionaryRoot/protocols/directory-naming.md) as applicable.
- When creating or updating Markdown documents, follow the [document layout]($dictionaryRoot/docs/specification.md#document-layout) and [document revision rules]($dictionaryRoot/protocols/versioning.md#document-revision-version).
$localCheckoutRule
"@
    'INTEGRATION.md' = @'
# External integration

Read [README.md](README.md) for the project purpose and for any resources explicitly documented for external use. Follow the usage, dependencies, and validation instructions supplied with the resource. If an interface or its supported use is unclear, report the gap before proceeding with integration.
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
$headerPattern = '\A\*\*Email:\*\* [^\n]*\n\*\*Version:\*\* (0|[1-9][0-9]*)\.([0-9])\.([0-9])\\?\n\*\*(?:Last Updated|Last updated):\*\* ([0-9]{4}-[0-9]{2}-[0-9]{2}(?: [0-9]{2}:[0-9]{2}:[0-9]{2})?)\n(?:\n)?'
foreach ($name in $documents.Keys) {
    $path = Join-Path $directory.FullName $name
    $template = $documents[$name] -replace '\r\n', "`n"
    $item = $existing | Where-Object Name -CEQ $name
    if (!$item) {
        if ($name -eq $readmeName -and !$Summary) {
            throw 'Supply -Summary when README.md needs to be created.'
        }
        if ($name -eq $agentsName) {
            $template += "`n$markdownRule`n$workflowRule"
        }
        $header = New-DocumentHeader $initialVersion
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
    if ($name -eq $agentsName) {
        if ($PreviousDictionaryBaseUri) {
            $previousRoot = $PreviousDictionaryBaseUri.AbsoluteUri.TrimEnd('/')
            $generatedLinkPattern = '\[(?:file naming protocol|directory naming protocol|document layout|document revision rules|Chinese writing and terminology rules|formula display rules|GitHub Markdown and math rules|Engineering Dictionary external project guide)\]\('
            $previousLinkPattern = $generatedLinkPattern + [regex]::Escape($previousRoot) + '(?=/)'
            $body = [regex]::Replace($body, $previousLinkPattern, {
                param([Text.RegularExpressions.Match]$Link)
                $Link.Value.Substring(0, $Link.Value.Length - $previousRoot.Length) + $dictionaryRoot
            })
        }
        $previousRule = $markdownRule.Replace('formula display rules', 'GitHub Markdown and math rules').Replace('#display) for formulas.', '#github-markdown-%E4%B8%8E%E6%95%B0%E5%AD%A6%E5%85%AC%E5%BC%8F) for Markdown and formulas.')
        $body = $body.Replace("$dictionaryRoot/SPECIFICATION.md#", "$dictionaryRoot/docs/specification.md#")
        $body = $body.Replace($previousRule, $markdownRule)
        $body = $body.Replace($legacyGuide, $externalGuide).Replace($legacyCheckoutRule, $localCheckoutRule)
    }
    $section = switch ($name) {
        { $_ -eq $readmeName } { $template.Substring($template.IndexOf('```mermaid')) }
        default { $template.Substring($template.IndexOf("`n`n") + 2) }
    }
    if (!$body.Contains($section)) {
        $body = $body.TrimEnd("`r", "`n") + "`n`n## Engineering Dictionary`n`n$section`n"
        $body = $body.TrimStart("`r", "`n")
    }
    if ($name -eq $agentsName -and !$body.Contains($markdownRule)) {
        $body = $body.Replace($section, "$section`n$markdownRule")
    }
    if ($name -eq $agentsName -and !$body.Contains($workflowRule)) {
        $body = $body.Replace($markdownRule, "$markdownRule`n$workflowRule")
    }
    $version = $initialVersion
    if ($metadata.Success) {
        $previousVersion = $metadata.Groups[1..3].Value -join '.'
        $previousDate = $metadata.Groups[4].Value
        $canonicalHeader = New-DocumentHeader $previousVersion $previousDate
        if ($original -ceq "$canonicalHeader`n`n$body") {
            Write-Output "Kept $name"
            continue
        }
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
    $updatedHeader = New-DocumentHeader $version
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
