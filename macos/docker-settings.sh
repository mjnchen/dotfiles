#!/bin/bash
#
# Apply Docker Desktop resource settings: memory and swap limits, Resource Saver.
# Changes only these keys in settings-store.json and leaves every other setting alone.
# Restarts Docker Desktop, so run it when no stack needs to stay up:
#   ./macos/docker-settings.sh
set -euo pipefail

# key=value, as settings-store.json spells them
SETTINGS=(
  "MemoryMiB=14336"        # 14 GiB of the Mac's 24 GB; mock UNC (ws-0) used 5.8 GiB
  "SwapMiB=2048"           # small cushion for peaks; raise memory, not swap, if containers get OOM-killed
  "UseResourceSaver=true"  # stop the VM when no containers are running
  # No disk cap: one only helps below Docker's usage + the Mac's free space, too tight on this Mac
)

FILE="$HOME/Library/Group Containers/group.com.docker/settings-store.json"

if [[ ! -f "$FILE" ]]; then
  echo "No Docker Desktop settings yet — launch Docker Desktop once, then re-run"
  exit 0
fi
# macOS blocks reading other apps' Group Containers without Full Disk Access
if ! cat "$FILE" >/dev/null 2>&1; then
  echo "Can't read $FILE — grant your terminal Full Disk Access (System Settings → Privacy & Security), then re-run"
  exit 1
fi

filter="."
for kv in "${SETTINGS[@]}"; do
  key="${kv%%=*}" value="${kv#*=}"
  current="$(jq -c --arg k "$key" 'if has($k) then .[$k] else "MISSING" end' "$FILE")"
  if [[ "$current" == '"MISSING"' ]]; then
    echo "  $key: not in this Docker Desktop version's settings — skipped, set it in Settings → Resources"
    continue
  fi
  echo "  $key: $current -> $value"
  filter="$filter | .[\"$key\"] = $value"
done

echo "==> Stopping Docker Desktop"
docker desktop stop
tmp="$(mktemp)"
jq "$filter" "$FILE" > "$tmp"
cat "$tmp" > "$FILE"   # write in place, keeping the file's permissions
rm -f "$tmp"
echo "==> Starting Docker Desktop"
docker desktop start
docker info --format '    Docker now has {{.NCPU}} CPUs and {{.MemTotal}} bytes of memory'
