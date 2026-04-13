[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$repoRoot = Split-Path -Parent $PSScriptRoot
$syncScript = Join-Path $PSScriptRoot "sync-skills.ps1"

Write-Host "Updating codex-home repo in $repoRoot"
git -C $repoRoot pull --ff-only
if ($LASTEXITCODE -ne 0) {
    throw "update-machine.ps1 failed while updating codex-home"
}

powershell -ExecutionPolicy Bypass -File $syncScript
if ($LASTEXITCODE -ne 0) {
    throw "update-machine.ps1 failed while running sync-skills.ps1"
}

Write-Host ""
Write-Host "Update complete."
Write-Host "Restart Codex if skills changed."
