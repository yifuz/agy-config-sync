$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot

$ptSrc = Join-Path $env:USERPROFILE '.gemini\antigravity\plugin_data\agy-powertools\settings.json'
$themeSrc = Join-Path $env:USERPROFILE '.gemini\config\plugins\night-city-2077-theme'

if (Test-Path $ptSrc) {
    Copy-Item -Force $ptSrc (Join-Path $repoRoot 'agy-powertools\settings.json')
    Write-Host "[ok] Synced local settings.json -> repo"
}
if (Test-Path $themeSrc) {
    $themeDst = Join-Path $repoRoot 'plugins\night-city-2077-theme'
    if (Test-Path $themeDst) { Remove-Item -Recurse -Force $themeDst }
    New-Item -ItemType Directory -Force -Path $themeDst | Out-Null
    Copy-Item -Recurse -Force "$themeSrc\*" $themeDst
    Write-Host "[ok] Synced local night-city-2077-theme -> repo"
}

Write-Host ""
Write-Host "Now run: git status && git add -A && git commit -m 'sync config' && git push"
