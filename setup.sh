#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "==> Homebrew: common packages"
brew bundle --file="$DOTFILES/brew/Brewfile"

echo "==> Homebrew: machine-specific packages"
if [[ -f ~/.Brewfile.personal ]]; then
  brew bundle --file=~/.Brewfile.personal
elif [[ -f ~/.Brewfile.work ]]; then
  brew bundle --file=~/.Brewfile.work
else
  echo "    No ~/.Brewfile.personal or ~/.Brewfile.work found — skipping"
fi

echo "==> npm: global packages"
xargs npm install -g < "$DOTFILES/npm/packages"

echo "==> Symlinks: zsh"
ln -sf "$DOTFILES/zsh/.zshrc" ~/.zshrc

echo "==> Symlinks: git"
ln -sf "$DOTFILES/git/.gitconfig" ~/.gitconfig
ln -sf "$DOTFILES/git/.gitignore_global" ~/.gitignore_global

echo "==> Symlinks: Starship"
mkdir -p ~/.config
ln -sf "$DOTFILES/starship/starship.toml" ~/.config/starship.toml

echo "==> Symlinks: tmux"
ln -sf "$DOTFILES/tmux/.tmux.conf" ~/.tmux.conf

echo "==> Symlinks: zellij"
mkdir -p ~/.config/zellij
ln -sf "$DOTFILES/zellij/config.kdl" ~/.config/zellij/config.kdl
ln -sfn "$DOTFILES/zellij/layouts" ~/.config/zellij/layouts

echo "==> Symlinks: btop"
mkdir -p ~/.config/btop
ln -sf "$DOTFILES/btop/btop.conf" ~/.config/btop/btop.conf

echo "==> Symlinks: lazygit"
mkdir -p "$HOME/Library/Application Support/lazygit"
ln -sf "$DOTFILES/lazygit/config.yml" "$HOME/Library/Application Support/lazygit/config.yml"

echo "==> Symlinks: Claude"
mkdir -p ~/.claude
ln -sf "$DOTFILES/claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sf "$DOTFILES/claude/statusline.sh" ~/.claude/statusline.sh
# settings.json is COPIED, not symlinked: auto-mode writes a machine/work-specific
# autoMode.environment block into ~/.claude/settings.json that must never reach this
# public repo. sync.sh applies the sanitized base while preserving that local block.
echo "==> Claude settings (copy + preserve local autoMode; not a symlink)"
chmod +x "$DOTFILES/claude/sync.sh"
bash "$DOTFILES/claude/sync.sh"
mkdir -p ~/.claude/skills
ln -sfn "$DOTFILES/claude/skills/ai-daily-news" ~/.claude/skills/ai-daily-news
ln -sfn "$DOTFILES/claude/skills/theme-switch" ~/.claude/skills/theme-switch
ln -sfn "$DOTFILES/claude/output-styles" ~/.claude/output-styles
CLAUDE_PROJECT_DIR="${HOME}/.claude/projects/-Users-mchen-Projects-personal-dotfiles"
mkdir -p "$CLAUDE_PROJECT_DIR"
ln -sf "$DOTFILES/claude/memory" "$CLAUDE_PROJECT_DIR/memory"

echo "==> Symlinks: Codex"
# AGENTS.md and hooks.json are user-authored (no secrets); auth lives in
# ~/.codex/auth.json and app state in config.toml — neither is tracked.
# Model defaults worth carrying to a new machine: see codex/config.toml.example
mkdir -p ~/.codex
ln -sf "$DOTFILES/codex/AGENTS.md" ~/.codex/AGENTS.md
ln -sf "$DOTFILES/codex/AGENTS.md" ~/AGENTS.md
ln -sf "$DOTFILES/codex/hooks.json" ~/.codex/hooks.json
# Rosé Pine syntax theme for the Codex TUI (no built-in); converted from sublime/Rosé Pine.sublime-color-scheme (rose-pine/sublime-text, MIT)
mkdir -p ~/.codex/themes
ln -sf "$DOTFILES/codex/themes/rose-pine.tmTheme" ~/.codex/themes/rose-pine.tmTheme
ln -sf "$DOTFILES/sublime/tokyonight_storm.tmTheme" ~/.codex/themes/tokyonight-storm.tmTheme
ln -sf "$DOTFILES/codex/themes/everforest-dark.tmTheme" ~/.codex/themes/everforest-dark.tmTheme

echo "==> Symlinks: Ghostty"
ln -sf "$DOTFILES/ghostty/config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
# Custom Ghostty themes (e.g. Vitesse Dark, not built in); Ghostty reads ~/.config/ghostty/themes
mkdir -p "$HOME/.config/ghostty"
ln -sfn "$DOTFILES/ghostty/themes" "$HOME/.config/ghostty/themes"

echo "==> Symlinks: VS Code"
ln -sf "$DOTFILES/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"

echo "==> VS Code: custom icon (run vscode/apply-icon.sh manually to apply)"
chmod +x "$DOTFILES/vscode/apply-icon.sh"

echo "==> Symlinks: Sublime Text"
SUBLIME_DIR="$HOME/Library/Application Support/Sublime Text"
mkdir -p "$SUBLIME_DIR/Packages/User" "$SUBLIME_DIR/Installed Packages"
ln -sf "$DOTFILES/sublime/Preferences.sublime-settings" "$SUBLIME_DIR/Packages/User/Preferences.sublime-settings"
# Kanagawa Dragon has no Package Control package; scheme from tinted-theming/tinted-sublime-text (MIT)
ln -sf "$DOTFILES/sublime/Kanagawa Dragon.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Kanagawa Dragon.sublime-color-scheme"
# Kanagawa Wave scheme from rebelot/kanagawa.nvim extras/tmTheme (MIT)
ln -sf "$DOTFILES/sublime/Kanagawa Wave.tmTheme" "$SUBLIME_DIR/Packages/User/Kanagawa Wave.tmTheme"
# Rose Pine and Rose Pine Moon schemes from rose-pine/sublime-text (MIT)
ln -sf "$DOTFILES/sublime/Rosé Pine.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Rosé Pine.sublime-color-scheme"
ln -sf "$DOTFILES/sublime/Rosé Pine Moon.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Rosé Pine Moon.sublime-color-scheme"
# Dracula scheme from dracula/sublime (MIT)
ln -sf "$DOTFILES/sublime/Dracula.tmTheme" "$SUBLIME_DIR/Packages/User/Dracula.tmTheme"
# Ayu Dark overrides (blue instead of gold accents), merged onto the ayu package's scheme
ln -sf "$DOTFILES/sublime/ayu-dark.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/ayu-dark.sublime-color-scheme"
# Vitesse Dark: no official Sublime package; scheme generated from antfu/vscode-theme-vitesse (MIT)
ln -sf "$DOTFILES/sublime/Vitesse Dark.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Vitesse Dark.sublime-color-scheme"
# TokyoNight Night scheme from folke/tokyonight.nvim extras/sublime (Apache-2.0)
ln -sf "$DOTFILES/sublime/tokyonight_night.tmTheme" "$SUBLIME_DIR/Packages/User/tokyonight_night.tmTheme"
# TokyoNight Storm scheme from folke/tokyonight.nvim extras/sublime (Apache-2.0)
ln -sf "$DOTFILES/sublime/tokyonight_storm.tmTheme" "$SUBLIME_DIR/Packages/User/tokyonight_storm.tmTheme"
# Everforest Dark scheme built from the sainnhe/everforest palette (MIT)
ln -sf "$DOTFILES/sublime/Everforest Dark.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Everforest Dark.sublime-color-scheme"
# Gruvbox Dark scheme built from the morhetz/gruvbox palette (MIT)
ln -sf "$DOTFILES/sublime/Gruvbox Dark.sublime-color-scheme" "$SUBLIME_DIR/Packages/User/Gruvbox Dark.sublime-color-scheme"
# Adaptive theme overrides so the Catppuccin file icons (Icons - Catppuccin, MIT) render at the right size
ln -sf "$DOTFILES/sublime/Adaptive.sublime-theme" "$SUBLIME_DIR/Packages/User/Adaptive.sublime-theme"
# Package Control installs anything listed in installed_packages (e.g. Catppuccin) on next launch
ln -sf "$DOTFILES/sublime/Package Control.sublime-settings" "$SUBLIME_DIR/Packages/User/Package Control.sublime-settings"
if [[ ! -f "$SUBLIME_DIR/Installed Packages/Package Control.sublime-package" ]]; then
  curl -fsSL -o "$SUBLIME_DIR/Installed Packages/Package Control.sublime-package" \
    "https://github.com/sublimehq/package_control/releases/latest/download/Package.Control.sublime-package"
fi

echo "==> Firefox: Betterfox user.js + firefox/user-overrides.js"
chmod +x "$DOTFILES/firefox/betterfox.sh"
"$DOTFILES/firefox/betterfox.sh"

echo "==> Firefox: personal page styles (firefox/userContent.css)"
chmod +x "$DOTFILES/firefox/user-content.sh"
"$DOTFILES/firefox/user-content.sh"

echo "==> Symlinks: Cursor"
if [[ -d "$HOME/Library/Application Support/Cursor/User" && -d ~/.cursor ]]; then
  ln -sf "$DOTFILES/cursor/rules" ~/.cursor/rules
  ln -sf "$DOTFILES/cursor/settings.json" "$HOME/Library/Application Support/Cursor/User/settings.json"
else
  echo "    Cursor not installed — skipping (uninstalled 2026-12-02; see macos/disk-cleanup.md)"
fi

echo "==> Symlinks: Obsidian"
# Vault path is machine-specific — set it in ~/.obsidian_vault (see obsidian/obsidian_vault.example)
if [[ -f ~/.obsidian_vault ]]; then
  OBSIDIAN_VAULT="$(cat ~/.obsidian_vault)"
  if [[ -d "$OBSIDIAN_VAULT/.obsidian" ]]; then
    # Only symlink if vault has its own .obsidian/ managed by dotfiles (not a self-managed git repo)
    if [[ ! -f "$OBSIDIAN_VAULT/.git" && ! -d "$OBSIDIAN_VAULT/.git" ]]; then
      for f in app.json appearance.json core-plugins.json graph.json; do
        ln -sf "$DOTFILES/obsidian/.obsidian/$f" "$OBSIDIAN_VAULT/.obsidian/$f"
      done
    else
      echo "    Vault is a git repo (self-managing config) — skipping symlinks"
    fi
  else
    echo "    Obsidian vault not found at $OBSIDIAN_VAULT — skipping"
  fi
else
  echo "    ~/.obsidian_vault not set — skipping (see obsidian/obsidian_vault.example)"
fi

echo "==> LaunchAgent: weekly Docker prune (build cache + dangling images)"
mkdir -p ~/Library/LaunchAgents
DOCKER_PRUNE_PLIST=~/Library/LaunchAgents/com.mchen.docker-prune.plist
chmod +x "$DOTFILES/macos/docker-prune.sh"
sed -e "s|__DOTFILES__|$DOTFILES|g" -e "s|__HOME__|$HOME|g" \
  "$DOTFILES/macos/com.mchen.docker-prune.plist" > "$DOCKER_PRUNE_PLIST"
launchctl unload "$DOCKER_PRUNE_PLIST" 2>/dev/null || true
launchctl load -w "$DOCKER_PRUNE_PLIST"

echo "==> gh: aliases"
gh alias set co 'pr checkout' --clobber >/dev/null

# Maya workspace symlinks (not automated — workspaces must exist first):
#   for i in 0 1 2 3 4; do
#     ln -s ~/Projects/maya-workspace-$i/maya ~/Projects/maya-ws$i
#   done

echo ""
echo "Done! Don't forget to:"
echo "  - Copy brew/Brewfile.personal.example to ~/.Brewfile.personal and customize"
echo "  - Copy zsh/.zshrc.personal.example to ~/.zshrc.personal and customize"
echo "  - Review ~/.claude/settings.local.json for machine-specific Claude settings"
