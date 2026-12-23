# Commits every change in this folder and pushes it live.
# Example: .\tools\deploy.ps1 "Update JoJo"
param([Parameter(Mandatory)][string]$Message)
$ErrorActionPreference = 'Stop'

function Invoke-Git {
    & git -C $root @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args[0]) failed. Nothing further was done." }
}

$root = (Resolve-Path (Split-Path $PSScriptRoot -Parent)).Path

# If this folder's .git is damaged, git silently uses a parent repo instead.
$top = Invoke-Git rev-parse --show-toplevel
if ((Resolve-Path $top).Path -ne $root) { throw "Git is using $top, not $root. This folder's .git is damaged; clone it again." }

$branch = Invoke-Git branch --show-current
if ($branch -ne 'master') { throw "You are on '$branch'. The live site deploys from master." }

Invoke-Git add --all
if (Invoke-Git status --porcelain) { Invoke-Git commit -m $Message }
Invoke-Git push origin master
Write-Host 'Pushed. https://mattwarneke.github.io updates in a minute or two.'
