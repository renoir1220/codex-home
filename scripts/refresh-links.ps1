[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$syncScript = Join-Path $PSScriptRoot "sync-skills.ps1"

if (!(Test-Path $syncScript)) {
    throw "Missing sync script: $syncScript"
}

powershell -ExecutionPolicy Bypass -File $syncScript -RefreshLinksOnly

if ($LASTEXITCODE -ne 0) {
    throw "refresh-links.ps1 failed while running sync-skills.ps1 -RefreshLinksOnly"
}

Write-Host ""
Write-Host "Links refreshed."
Write-Host "Restart Codex if needed."
