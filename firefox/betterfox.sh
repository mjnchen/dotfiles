#!/bin/bash
#
# Install (or update) Betterfox into the default Firefox and Zen profiles.
# Downloads user.js (Firefox) or zen/user.js (Zen) from the latest Betterfox
# release, appends firefox/user-overrides.js (later prefs win), and writes it
# to the profile.
#
# Run by setup.sh. Re-run any time to pick up a new Betterfox release
# or changed overrides:  ./firefox/betterfox.sh [zen|firefox|both]   (default: both)
# Prefs apply on the next browser restart.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")/.." && pwd)"

TARGET="${1:-both}"
case "$TARGET" in
  zen|firefox|both) ;;
  *) echo "Usage: $0 [zen|firefox|both]" >&2; exit 1 ;;
esac

TAG="$(curl -fsSL https://api.github.com/repos/yokoffing/Betterfox/releases/latest \
  | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p')"
if [[ -z "$TAG" ]]; then
  echo "    Could not look up the latest Betterfox release — skipping"
  exit 0
fi

# install_betterfox <label> <app support dir> <user.js path in the Betterfox repo>
install_betterfox() {
  local label="$1" app_dir="$2" src="$3"

  if [[ ! -f "$app_dir/profiles.ini" ]]; then
    echo "    No $label profile yet — launch $label once, then re-run this script"
    return 0
  fi
  # macOS can block reading another app's data folder (stat works, open fails)
  if ! cat "$app_dir/profiles.ini" >/dev/null 2>&1; then
    echo "    Can't read $label's profiles.ini — grant your terminal Full Disk Access (System Settings → Privacy & Security), then re-run"
    return 0
  fi

  # installs.ini names the profile each install actually uses;
  # fall back to the Default=1 profile in profiles.ini.
  local profile
  profile="$(awk -F= '$1=="Default"{print $2; exit}' "$app_dir/installs.ini" 2>/dev/null || true)"
  if [[ -z "$profile" ]]; then
    profile="$(awk -F= '/^\[/{p=""} $1=="Path"{p=$2} $1=="Default" && $2=="1" && p{print p; exit}' "$app_dir/profiles.ini")"
  fi
  local profile_dir="$app_dir/$profile"
  if [[ -z "$profile" || ! -d "$profile_dir" ]]; then
    echo "    Could not find the default $label profile — skipping"
    return 0
  fi

  local tmp
  tmp="$(mktemp)"
  curl -fsSL "https://raw.githubusercontent.com/yokoffing/Betterfox/$TAG/$src" -o "$tmp"
  grep -q "Betterfox\|BetterZen" "$tmp"  # sanity check before touching the profile
  {
    echo ""
    echo "// ---- firefox/user-overrides.js from dotfiles ----"
    cat "$DOTFILES/firefox/user-overrides.js"
  } >> "$tmp"

  # Keep a hand-written user.js once, rather than silently replacing it.
  if [[ -f "$profile_dir/user.js" ]] && ! grep -q "Betterfox\|BetterZen" "$profile_dir/user.js"; then
    cp "$profile_dir/user.js" "$profile_dir/user.js.bak"
    echo "    Backed up existing user.js to user.js.bak"
  fi
  cp "$tmp" "$profile_dir/user.js"
  rm -f "$tmp"
  echo "    Betterfox $TAG ($src) installed to $label profile $profile (restart $label to apply)"
}

if [[ "$TARGET" != zen ]]; then
  install_betterfox Firefox "$HOME/Library/Application Support/Firefox" user.js
fi
if [[ "$TARGET" != firefox ]]; then
  install_betterfox Zen "$HOME/Library/Application Support/zen" zen/user.js
fi
