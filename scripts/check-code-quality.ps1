[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repository = Split-Path -Parent $PSScriptRoot
$paths = @(git -C $repository -c core.quotePath=false ls-files --cached --others --exclude-standard)
if ($LASTEXITCODE -ne 0) {
    throw 'Unable to inventory repository files.'
}

$powerShellExtensions = '.ps1', '.psm1', '.psd1'
$literalTokenKinds = 'StringLiteral', 'StringExpandable', 'HereStringLiteral', 'HereStringExpandable', 'Generic'
$absolutePathPattern = '^(?:[A-Za-z]:[\\/]|\\\\[^\\]|//[^/]|/(?:home|Users|etc|tmp|var|opt|mnt|usr|root|private|srv|dev)(?:/|$))'
$credentialPattern = '-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----|\b(?:AKIA|ASIA)[A-Z0-9]{16}\b|\bgh[pousr]_[A-Za-z0-9]{36}\b|\bgithub_pat_[A-Za-z0-9_]{50,}\b'
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$issues = [Collections.Generic.List[string]]::new()
$checked = 0
foreach ($relativePath in ($paths | Sort-Object -Unique -CaseSensitive)) {
    $path = Join-Path $repository $relativePath
    if ([IO.Path]::GetExtension($path) -notin $powerShellExtensions -or !(Test-Path -LiteralPath $path -PathType Leaf)) {
        continue
    }

    $source = $utf8.GetString([IO.File]::ReadAllBytes($path)).TrimStart([char]0xFEFF)
    $tokens = $null
    $parseErrors = $null
    $null = [Management.Automation.Language.Parser]::ParseInput($source, $path, [ref]$tokens, [ref]$parseErrors)
    $checked++
    foreach ($parseError in $parseErrors) {
        $issues.Add(('{0}:{1}: {2}' -f $relativePath, $parseError.Extent.StartLineNumber, $parseError.Message))
    }
    $pendingTokens = [Collections.Generic.Queue[Management.Automation.Language.Token]]::new()
    foreach ($token in $tokens) {
        $pendingTokens.Enqueue($token)
    }
    while ($pendingTokens.Count) {
        $token = $pendingTokens.Dequeue()
        if ($token -is [Management.Automation.Language.StringExpandableToken]) {
            foreach ($nestedToken in $token.NestedTokens) {
                $pendingTokens.Enqueue($nestedToken)
            }
        }
        $location = '{0}:{1}' -f $relativePath, $token.Extent.StartLineNumber
        if ($token.Kind -eq 'Comment') {
            $shebang = $token.Extent.StartOffset -eq 0 -and $token.Text.StartsWith('#!/')
            if (!$shebang -and $token.Text -notmatch '^#requires\s+-\w') {
                $issues.Add("$location PowerShell source comment.")
            }
        }
        if ($token.Kind -in $literalTokenKinds) {
            $literal = $token.Text.TrimStart('"', "'")
            if ($literal -cmatch $absolutePathPattern) {
                $issues.Add("$location absolute filesystem path literal.")
            }
            if ($literal -cmatch $credentialPattern) {
                $issues.Add("$location credential-shaped literal.")
            }
        }
    }
}

if ($issues.Count) {
    throw ($issues -join [Environment]::NewLine)
}
Write-Output "Checked $checked PowerShell source files."
