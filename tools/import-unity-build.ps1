# Replaces a game's web build with a fresh Unity WebGL export.
# Example: .\tools\import-unity-build.ps1 -Game JoJosAdventure -From "C:\path\to\export"
param(
    [Parameter(Mandatory)][string]$Game,
    [Parameter(Mandatory)][string]$From
)
$ErrorActionPreference = 'Stop'

$root = Split-Path $PSScriptRoot -Parent
$gameDir = Join-Path $root $Game
if ($Game -notmatch '^[\w-]+$' -or -not (Test-Path -LiteralPath (Join-Path $gameDir 'index.html'))) {
    throw "No game page at $gameDir\index.html. Copy an existing game's index.html there first."
}

$source = Join-Path $From 'Build'
if (-not (Test-Path -LiteralPath $source)) { throw "No Build folder in $From. Point -From at the Unity WebGL export." }

# Check everything before touching the current build.
$copies = @{}
foreach ($suffix in 'loader.js', 'framework.js', 'data', 'wasm') {
    $found = @(Get-ChildItem -LiteralPath $source -File | Where-Object { $_.Name.EndsWith(".$suffix") })
    if ($found.Count -ne 1) {
        throw "Expected one *.$suffix in $source, found $($found.Count). In Unity, set Player Settings > Publishing Settings > Compression Format to Disabled, then export to an empty folder."
    }
    if ($found[0].Length -ge 100MB) { throw "$($found[0].Name) is over GitHub's 100 MB file limit." }
    $copies["WebGL.$suffix"] = $found[0].FullName
}

$target = Join-Path $gameDir 'Build'
New-Item -ItemType Directory -Force $target | Out-Null
foreach ($name in $copies.Keys) {
    Copy-Item -LiteralPath $copies[$name] -Destination (Join-Path $target $name) -Force
}

$streaming = Join-Path $From 'StreamingAssets'
if (Test-Path -LiteralPath $streaming) { Copy-Item -LiteralPath $streaming -Destination $gameDir -Recurse -Force }

Write-Host "Imported $Game. Preview it with: node tools/serve.mjs"
