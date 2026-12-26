#!/bin/bash
#
# Personal page styles: copy firefox/userContent.css into the default Firefox
# and Zen profiles. It centers printed images on the page, like Chromium does.
#
# Run by setup.sh after betterfox.sh, whose user.js turns on loading of this file.
# Re-run after editing the CSS, then restart the browser.
# To turn it off on one machine: export CENTER_PRINTED_IMAGES=0 and re-run,
# which removes the installed copy.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")/.." && pwd)"
MARKER="from dotfiles"  # first line of our CSS; tells our copy from a hand-written one

# install_user_content <label> <app support dir>
install_user_content() {
  local label="$1" app_dir="$2"

  if ! cat "$app_dir/profiles.ini" >/dev/null 2>&1; then
    echo "    No readable $label profile — skipping"
    return 0
  fi

  # Same profile lookup as betterfox.sh
  local profile
  profile="$(awk -F= '$1=="Default"{print $2; exit}' "$app_dir/installs.ini" 2>/dev/null || true)"
  if [[ -z "$profile" ]]; then
    profile="$(awk -F= '/^\[/{p=""} $1=="Path"{p=$2} $1=="Default" && $2=="1" && p{print p; exit}' "$app_dir/profiles.ini")"
  fi
  if [[ -z "$profile" || ! -d "$app_dir/$profile" ]]; then
    echo "    Could not find the default $label profile — skipping"
    return 0
  fi

  local css="$app_dir/$profile/chrome/userContent.css"
  if [[ "${CENTER_PRINTED_IMAGES:-1}" == 0 ]]; then
    if [[ -f "$css" ]] && grep -q "$MARKER" "$css"; then
      rm "$css"
    fi
    echo "    Centered image printing is off for $label"
    return 0
  fi

  mkdir -p "$(dirname "$css")"
  if [[ -f "$css" ]] && ! grep -q "$MARKER" "$css"; then
    cp "$css" "$css.bak"
    echo "    Backed up existing userContent.css to userContent.css.bak"
  fi
  cp "$DOTFILES/firefox/userContent.css" "$css"
  echo "    userContent.css installed to $label profile $profile (restart $label to apply)"
}

install_user_content Firefox "$HOME/Library/Application Support/Firefox"
install_user_content Zen "$HOME/Library/Application Support/zen"
