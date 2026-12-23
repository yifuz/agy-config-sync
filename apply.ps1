$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot

$ptDataDir = Join-Path $env:USERPROFILE '.gemini\antigravity\plugin_data\agy-powertools'
$ptDst = Join-Path $ptDataDir 'settings.json'
$themeDst = Join-Path $env:USERPROFILE '.gemini\config\plugins\night-city-2077-theme'

# 1. Restore agy-powertools settings.json (with backup if already exists)
New-Item -ItemType Directory -Force -Path $ptDataDir | Out-Null
if (Test-Path $ptDst) {
    $ts = Get-Date -Format 'yyyyMMdd-HHmmss'
    Copy-Item -Force $ptDst "$ptDst.bak-$ts"
    Write-Host "[backup] Existing settings backed up to $ptDst.bak-$ts"
}
Copy-Item -Force (Join-Path $repoRoot 'agy-powertools\settings.json') $ptDst
Write-Host "[ok] Applied agy-powertools settings -> $ptDst"

# 2. Install/update night-city-2077-theme plugin
if (Test-Path $themeDst) {
    Remove-Item -Recurse -Force $themeDst
}
New-Item -ItemType Directory -Force -Path $themeDst | Out-Null
Copy-Item -Recurse -Force (Join-Path $repoRoot 'plugins\night-city-2077-theme\*') $themeDst
Write-Host "[ok] Installed night-city-2077-theme -> $themeDst"

Write-Host ""
Write-Host "Done! Please restart Antigravity Desktop, then enable 'night-city-2077-theme' in Plugins and select 'Night City 2077' in Appearance settings."
