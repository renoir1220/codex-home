[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$repoRoot = Split-Path -Parent $PSScriptRoot
$syncScript = Join-Path $PSScriptRoot "sync-skills.ps1"

if (!(Test-Path $syncScript)) {
    throw "Missing sync script: $syncScript"
}

Write-Host "Bootstrapping this machine from $repoRoot"
powershell -ExecutionPolicy Bypass -File $syncScript

if ($LASTEXITCODE -ne 0) {
    throw "bootstrap-machine.ps1 failed while running sync-skills.ps1"
}

Write-Host ""
Write-Host "Bootstrap complete."
Write-Host "Restart Codex now."
