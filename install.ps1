# Installs or updates SUTI-experten for AI coding tools that read Agent Skills
# (Claude Code, Codex, GitHub Copilot, Gemini CLI, Cursor and others).
#
#   irm https://raw.githubusercontent.com/SUTI-se/suti-experten/main/install.ps1 | iex
#
# The script downloads the latest release from GitHub and copies the skill
# folder to ~\.agents\skills\ and, if Claude Code is present, ~\.claude\skills\.
# It replaces an earlier installation of the same skill and touches nothing else.
$ErrorActionPreference = 'Stop'

$name = 'suti-experten'
$url = if ($env:SUTI_EXPERTEN_URL) { $env:SUTI_EXPERTEN_URL } else { 'https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill.zip' }
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("suti-experten-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $tmp | Out-Null

try {
    Write-Host 'Downloading SUTI-experten ...'
    $zip = Join-Path $tmp 'skill.zip'
    if ($url -match '^https?://') { Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing } else { Copy-Item $url $zip }
    Expand-Archive -Path $zip -DestinationPath $tmp
    $source = Join-Path $tmp $name
    if (-not (Test-Path (Join-Path $source 'SKILL.md'))) {
        throw "The downloaded archive does not contain $name\SKILL.md. Nothing was installed."
    }

    $targets = @(Join-Path $HOME '.agents\skills')
    if ((Test-Path (Join-Path $HOME '.claude')) -or (Get-Command claude -ErrorAction SilentlyContinue)) {
        $targets += Join-Path $HOME '.claude\skills'
    }
    foreach ($dir in $targets) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        $target = Join-Path $dir $name
        if (Test-Path $target) { Remove-Item -Recurse -Force $target }
        Copy-Item -Recurse $source $target
        Write-Host "Installed in $target"
    }

    $versions = (Get-ChildItem (Join-Path $source 'references') | Sort-Object Name -Descending | ForEach-Object Name) -join ' '
    Write-Host "SUTI versions included: $versions"
    Write-Host 'Done. Start a new session in your tool and ask a question about SUTI.'
}
finally {
    Remove-Item -Recurse -Force $tmp
}
