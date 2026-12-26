# dotfiles

Personal configuration files, managed via symlinks.

## Contents

| File / Directory | Symlink |
|---|---|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.zshrc.personal.example` | `~/.zshrc.personal` (copy & customize, not symlinked) |
| `zsh/.zshrc.work.example` | `~/.zshrc.work` (copy & customize, not symlinked) |
| `git/.gitconfig` | `~/.gitconfig` |
| `git/.gitignore_global` | `~/.gitignore_global` |
| `git/hooks/pre-push` | `.git/hooks/pre-push` (shows diff summary before push) |
| `brew/Brewfile` | common packages — run `brew bundle` to install |
| `brew/Brewfile.work.example` | `~/.Brewfile.work` (copy & customize, not symlinked) |
| `brew/Brewfile.personal.example` | `~/.Brewfile.personal` (copy & customize, not symlinked) |
| `npm/packages` | global npm packages — installed by `setup.sh` |
| `setup.sh` | one-shot setup script for new machines |
| `ghostty/config` | `~/Library/Application Support/com.mitchellh.ghostty/config` |
| `sublime/Preferences.sublime-settings` | `~/Library/Application Support/Sublime Text/Packages/User/Preferences.sublime-settings` |
| `firefox/user-overrides.js` | Appended to [Betterfox](https://github.com/yokoffing/Betterfox) `user.js` in the default Firefox profile by `firefox/betterfox.sh` (re-run to update) |
| `firefox/userContent.css` | `chrome/userContent.css` in the default Firefox and Zen profiles, copied by `firefox/user-content.sh`; prints images opened in their own tab centered on the page at normal size, like Chromium. To turn it off on one machine, `export CENTER_PRINTED_IMAGES=0` in its `~/.zshrc.personal` or `~/.zshrc.work`, then re-run the script |
| `vscode/settings.json` | `~/Library/Application Support/Code/User/settings.json` |
| `vscode/default_dark.icns` | `/Applications/Visual Studio Code.app/Contents/Resources/Code.icns` |
| `cursor/rules/` | `~/.cursor/rules` (Cursor is uninstalled for now — see `macos/disk-cleanup.md`) |
| `claude/statusline.sh` | `~/.claude/statusline.sh` |
| `macos/defaults.sh` | macOS system defaults — run manually after fresh install |
| `macos/cleanup.sh` | macOS cleanup of known-defunct launch agents / login items — safe to re-run |
| `macos/disk-cleanup.md` | Disk cleanup notes: tools, safe-to-clear caches, what's left to reclaim, Cursor archive |
| `macos/docker-settings.sh` | Docker Desktop memory/swap limits + Resource Saver — run manually (restarts Docker; needs Full Disk Access) |

## Setup

Clone the repo and run the setup script:

```bash
git clone git@github.com:mjnchen/dotfiles.git ~/Projects/personal/dotfiles
cd ~/Projects/personal/dotfiles

# Copy and customize machine-specific files first
cp brew/Brewfile.personal.example ~/.Brewfile.personal  # or Brewfile.work.example
cp zsh/.zshrc.personal.example ~/.zshrc.personal        # then customize

# Run setup
./setup.sh
```

### Claude Code statusline (manual)

The statusline script is symlinked by `setup.sh`, but you also need to add the following to `~/.claude/settings.json` manually:

```json
"statusLine": {
  "type": "command",
  "command": "~/.claude/statusline.sh"
}
```

### VS Code icon (optional, manual)

```bash
cp $(pwd)/vscode/default_dark.icns "/Applications/Visual Studio Code.app/Contents/Resources/Code.icns"
touch "/Applications/Visual Studio Code.app"
sudo rm -rf /Library/Caches/com.apple.iconservices.store
killall Dock
```

### Browsers: Dark Reader (manual)

Browsers stay stock (no theme extensions); eye comfort comes from [Dark Reader](https://darkreader.org), which darkens every site, not just ones with their own dark mode. Extensions come from the stores, so nothing is checked in here.

1. Set each browser to follow macOS: Chrome → Settings → Appearance → Mode → **Device**; Brave → Appearance → Brave colors → **Same as macOS**; Firefox → Settings → General → Website appearance → **Automatic**. Keep macOS on Auto light/dark (System Settings → Appearance).
2. Install Dark Reader for [Chrome / Brave](https://chromewebstore.google.com/detail/eimadpbcbfnmbkopoojfekhnkhdbieeh) or [Firefox](https://addons.mozilla.org/en-US/firefox/addon/darkreader/).
3. In Dark Reader → Settings → Automation, choose **System color scheme**, so pages are dark only when macOS is.
4. Tune for comfort: lower **Brightness** a little, add some **Sepia** if you like. Optional Catppuccin Mocha colors (Settings → Colors, dark scheme): background `#1e1e2e`, text `#cdd6f4`.
5. If a site renders oddly, toggle Dark Reader off for that site from its toolbar popup.
- **Safari**: no extension needed beyond following macOS.

### A different theme on one machine

The shared configs read optional local files that aren't in the repo, so one machine can differ without blocking `git pull`:

- Ghostty: `~/.config/ghostty/local.conf`, e.g. `theme = Solarized Dark Higher Contrast`.
- fzf, bat, Starship (`STARSHIP_CONFIG`) and lazygit (`LG_CONFIG_FILE`): set them in `~/.zshrc.theme`.

VS Code and Sublime can't read a second file, so they need a local copy of their settings in place of the symlink; `~/.zshrc.theme` can rebuild it when the repo version changes. To go back to the shared theme, delete both files and re-run `setup.sh`, which restores the symlinks.

### Browsers: Zen (manual)

Zen (Firefox-based, installed from the Brewfile) gets the same Betterfox treatment as Firefox: `firefox/betterfox.sh` writes `zen/user.js` from the latest Betterfox release plus `firefox/user-overrides.js` into Zen's default profile (`~/Library/Application Support/zen`). Launch Zen once first, then re-run `./firefox/betterfox.sh`, and restart Zen.

Extensions come from the Firefox add-on store (Zen uses it), so nothing is checked in:

- [Dark Reader](https://addons.mozilla.org/en-US/firefox/addon/darkreader/): steps 3-5 of the Dark Reader section above apply.
- [uBlock Origin](https://addons.mozilla.org/en-US/firefox/addon/ublock-origin/): blocks YouTube ads.
- [Auto Tab Discard](https://addons.mozilla.org/en-US/firefox/addon/auto-tab-discard/): unloads idle tabs. Import `firefox/auto-tab-discard-preferences.json` (options → Import): 30-minute timer, pinned tabs protected, everything else default. Import replaces all its settings; re-export after tweaking and overwrite the file.
- [Bitwarden](https://addons.mozilla.org/en-US/firefox/addon/bitwarden-password-manager/) and [OneTab](https://addons.mozilla.org/en-US/firefox/addon/onetab/).

Zen already has vertical tabs, workspaces, and split view. Everything else stays at default: no mods (Dark Reader handles colors) and default keybindings.

Workspaces and Essentials live in a compressed session file, not in any config, so recreate them by hand (workspace icon → Edit):

- **Work** and **Personal**: default container, theme color doesn't matter.
- Essentials: none yet. Add them via right-click on a tab → Add to Essentials, and list them here.

### Docker: Docker Desktop, not OrbStack

Docker Desktop is the runtime (`DOCKER_HOST` in `zsh/.zshrc`). OrbStack was tested against it on 2026-12-02 and removed. To retry it, the toggle that switched between the two is in commit `5490fa5`.

Test: `make fresh-maya MCP_TOPOLOGY=hub RALPH_RECIPES=1 ENABLE_TENANTS=default` in a separate maya instance (`maya-workspace-4`), run one runtime at a time, both starting from no images and no build cache. Each runtime did a cold run (builds every image) and then a cached run. Docker Desktop had a 15.6 GiB memory cap and OrbStack 8 GiB. One run per runtime.

| | Docker Desktop | OrbStack |
|---|---|---|
| Cold run | 740 s | 739 s |
| Cached run (the everyday case) | **198 s** | **237 s** (+20%) |
| Container memory (`docker stats` sum) | 3.7 GB | 3.6 GB |

- OrbStack lost its time creating, recreating and removing containers, 2–4× slower: `tenant-stacks` took 15 s vs 71 s, `naisa-services` 31 s vs 64 s, `nuke` 13 s vs 30 s.
- Postgres I/O was not the cause: the database-heavy steps (`seed-all-enabled-tenants`, `sync-athena-naisa-shared`) were faster on OrbStack.
- No memory saving: containers used the same memory on both. To use less memory, lower Docker Desktop's limit instead; one default-tenant stack needs about 4 GB.

Docker Desktop settings (Settings → Resources): **14 GiB memory** of the Mac's 24 GB (mock UNC in ws-0 used 5.8 GiB), **2 GB swap**, Resource Saver on, CPUs at 10. No disk cap: a cap only helps when it's below Docker's usage plus the Mac's free space, and that's too tight on this Mac. Free Mac disk space instead. The weekly `docker-prune` LaunchAgent clears the build cache.

`macos/docker-settings.sh` applies the same memory, swap and Resource Saver values on a new Mac. It changes only those keys in `settings-store.json`, restarts Docker Desktop, and needs Full Disk Access for the terminal that runs it.

