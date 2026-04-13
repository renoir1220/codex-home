[CmdletBinding()]
param(
    [switch]$RefreshLinksOnly
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$repoRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $repoRoot "config\\skills.json"

if (!(Test-Path $manifestPath)) {
    throw "Manifest not found: $manifestPath"
}

if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    throw "git is required but was not found on PATH."
}

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)]
        [scriptblock]$Script,
        [Parameter(Mandatory = $true)]
        [string]$Description
    )

    & $Script
    if ($LASTEXITCODE -ne 0) {
        throw "$Description failed with exit code $LASTEXITCODE"
    }
}

function Resolve-ManagedPath {
    param([string]$Path)
    return [Environment]::ExpandEnvironmentVariables($Path)
}

function Ensure-ParentDirectory {
    param([string]$Path)
    $parent = Split-Path -Parent $Path
    if ($parent -and !(Test-Path $parent)) {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
    }
}

function Ensure-GitCheckout {
    param(
        [string]$Repo,
        [string]$Branch,
        [string]$Destination
    )

    Ensure-ParentDirectory -Path $Destination

    if (Test-Path (Join-Path $Destination ".git")) {
        Write-Host "Updating $Destination"
        Invoke-Checked -Description "git fetch for $Destination" -Script { git -C $Destination fetch --prune origin | Out-Null }
        Invoke-Checked -Description "git checkout $Branch for $Destination" -Script { git -C $Destination checkout $Branch | Out-Null }
        Invoke-Checked -Description "git pull for $Destination" -Script { git -C $Destination pull --ff-only origin $Branch | Out-Null }
    }
    elseif (Test-Path $Destination) {
        throw "Destination exists but is not a git repo: $Destination"
    }
    else {
        Write-Host "Cloning $Repo -> $Destination"
        Invoke-Checked -Description "git clone for $Destination" -Script { git clone --single-branch --branch $Branch $Repo $Destination | Out-Null }
    }
}

function Remove-ManagedTarget {
    param([string]$Path)

    if (Test-Path $Path) {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
}

function Ensure-Junction {
    param(
        [string]$Source,
        [string]$Target
    )

    if (!(Test-Path $Source)) {
        throw "Junction source does not exist: $Source"
    }

    Ensure-ParentDirectory -Path $Target
    Remove-ManagedTarget -Path $Target

    Write-Host "Linking $Target -> $Source"
    Invoke-Checked -Description "mklink for $Target" -Script { cmd /c mklink /J "$Target" "$Source" | Out-Null }
}

$manifest = Get-Content -Raw $manifestPath | ConvertFrom-Json

foreach ($repo in $manifest.repos) {
    $cloneTo = Resolve-ManagedPath $repo.cloneTo

    if (-not $RefreshLinksOnly) {
        Ensure-GitCheckout -Repo $repo.repo -Branch $repo.branch -Destination $cloneTo
    }

    foreach ($link in $repo.links) {
        $sourcePath = Join-Path $cloneTo $link.source
        $targetPath = Resolve-ManagedPath $link.target
        Ensure-Junction -Source $sourcePath -Target $targetPath
    }
}

Write-Host ""
Write-Host "Skill sync complete."
Write-Host "Restart Codex to refresh discovered skills."
