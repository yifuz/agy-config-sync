#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PT_DATA_DIR="$HOME/.gemini/antigravity/plugin_data/agy-powertools"
PT_DST="$PT_DATA_DIR/settings.json"
THEME_DST="$HOME/.gemini/config/plugins/night-city-2077-theme"

# 1. Restore agy-powertools settings.json (with backup if already exists)
mkdir -p "$PT_DATA_DIR"
if [ -f "$PT_DST" ]; then
  TS="$(date +%Y%m%d-%H%M%S)"
  cp "$PT_DST" "$PT_DST.bak-$TS"
  echo "[backup] Existing settings backed up to $PT_DST.bak-$TS"
fi
cp "$REPO_ROOT/agy-powertools/settings.json" "$PT_DST"
echo "[ok] Applied agy-powertools settings -> $PT_DST"

# 2. Install/update night-city-2077-theme plugin
rm -rf "$THEME_DST"
mkdir -p "$THEME_DST"
cp -R "$REPO_ROOT/plugins/night-city-2077-theme/." "$THEME_DST/"
echo "[ok] Installed night-city-2077-theme -> $THEME_DST"

echo ""
echo "Done! Please restart Antigravity Desktop, then enable 'night-city-2077-theme' in Plugins and select 'Night City 2077' in Appearance settings."
