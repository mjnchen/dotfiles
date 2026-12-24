---
name: theme-switch
description: Switch every app in the dotfiles repo (Ghostty, Starship, Zellij, lazygit, fzf/bat, VS Code, Cursor, Sublime, Codex TUI and app, Claude app, Slack) to one color theme. Use when the user says "switch to <theme>", "go back to Mocha", "try Rosé Pine Moon", or asks which theme is active.
---

# Theme switch

The user's theme set: **Catppuccin Mocha, Catppuccin Macchiato, Rosé Pine, Rosé Pine Moon, TokyoNight Night, TokyoNight Storm, Kanagawa Dragon, Dracula Soft, Solarized Dark, Solarized Light** (the only light theme; see "Light themes"). A theme outside the set: follow "Filling a gap" and add it to the table.

Repo: `~/Projects/personal/dotfiles` (paths below are relative to it). Most configs keep every theme as a commented-out line; switching = comment out the active line, uncomment the target. Never delete the other options.

## Steps

1. Find the active theme: `grep -nE '^theme' ghostty/config` and `grep -n '^palette' starship/starship.toml`.
2. Edit every file in the table below. Where a cell says **gap**, do "Filling a gap" first (or tell the user and skip that app).
3. Verify: re-grep each file so exactly one theme line is active per app; for `~/.codex/config.toml` check the `[tui]` `theme =` line.
4. Hand the user the checklist from "User does by hand" with the exact values for the target theme.
5. Update the theme lines in memory (`project_dotfiles.md`: current theme + date) and offer a commit in the style `Theme trials: switch everything to <Theme>`. Ask before committing.

## Files I edit

| App | File | Line to toggle |
|---|---|---|
| Ghostty | `ghostty/config` | `theme = …` (built-in names) |
| Starship | `starship/starship.toml` | `palette = '…'` (palettes defined lower in the file) |
| Zellij | `zellij/config.kdl` | `theme "…"` (built-in or a custom block in `themes {}`) |
| lazygit | `lazygit/config.yml` | whole `gui: theme:` block, each block commented with `# ` |
| fzf | `zsh/.zshrc` | `export FZF_DEFAULT_OPTS=…` under the theme's comment |
| bat | `zsh/.zshrc` | `export BAT_THEME=…` |
| VS Code | `vscode/settings.json` | `"workbench.colorTheme": …` |
| Cursor | `cursor/settings.json` | same key |
| Sublime | `sublime/Preferences.sublime-settings` | `"color_scheme": …` |
| Codex TUI | `~/.codex/config.toml` (not in repo) | `[tui]` → `theme = "…"` |
| Codex app | `~/.codex/config.toml` | `appearanceDarkCodeThemeId` + `[desktop.appearanceDarkChromeTheme]` accent/ink/surface |

## Values per theme

| | Mocha | Macchiato | Rosé Pine | Rosé Pine Moon | TN Night | TN Storm | Kanagawa Dragon | Dracula Soft |
|---|---|---|---|---|---|---|---|---|
| Ghostty | `Catppuccin Mocha` | `Catppuccin Macchiato` | `Rose Pine` | `Rose Pine Moon` | `TokyoNight Night` | `TokyoNight Storm` | `Kanagawa Dragon` | **gap** (no built-in; `Dracula` is the fallback) |
| Starship | `catppuccin_mocha` | `catppuccin_macchiato` | `rose_pine` | `rose_pine_moon` | `tokyonight_night` | `tokyonight_storm` | `kanagawa_dragon` | `dracula` |
| Zellij | `catppuccin-mocha` | `catppuccin-macchiato` | `rose-pine` | `rose-pine-moon` | `tokyo-night-dark` | `tokyo-night-storm` | `kanagawa-dragon` | `dracula` |
| lazygit | Catppuccin Mocha block | **gap** | Rose Pine block | Rose Pine Moon block | TokyoNight Night block | TokyoNight Storm block | Kanagawa Dragon block | Dracula block |
| fzf | Catppuccin Mocha line | **gap** | Rose Pine line | Rose Pine Moon line | TokyoNight Night line | TokyoNight Storm line | Kanagawa Dragon line | Dracula line |
| bat | `Catppuccin Mocha` | `Catppuccin Macchiato` | `ansi` | `ansi` | `ansi` | `ansi` | `ansi` | `Dracula` |
| VS Code / Cursor | `Catppuccin Mocha` | `Catppuccin Macchiato` | `Rosé Pine` | `Rosé Pine Moon` | `Tokyo Night` | `Tokyo Night Storm` | `Kanagawa Dragon` | `Dracula Theme Soft` |
| Sublime | `Catppuccin Mocha.sublime-color-scheme` | `Catppuccin Macchiato.sublime-color-scheme` | `Rosé Pine.sublime-color-scheme` | `Rosé Pine Moon.sublime-color-scheme` | `Packages/User/tokyonight_night.tmTheme` | `Packages/User/tokyonight_storm.tmTheme` | `Kanagawa Dragon.sublime-color-scheme` | **gap** (`Packages/User/Dracula.tmTheme` fallback) |
| Codex TUI | `catppuccin-mocha` | `catppuccin-macchiato` | `rose-pine` (custom) | **gap** | **gap** | `tokyonight-storm` (custom: symlink of `sublime/tokyonight_storm.tmTheme`) | **gap** | `dracula` (closest) |
| Codex app code theme | `catppuccin` | `catppuccin` | `rose-pine` | `rose-pine` | `tokyo-night` | `tokyo-night` | check built-ins | `dracula` |

Solarized (added 2026-12-17; the user used Solarized Dark in the past but found it low-contrast on 2026-11-12, added anyway as a classic):

| | Solarized Dark | Solarized Light |
|---|---|---|
| Ghostty | `iTerm2 Solarized Dark` | `iTerm2 Solarized Light` |
| Starship | `solarized_dark` | `solarized_light` |
| Zellij | `solarized-dark` | `solarized-light` |
| lazygit | Solarized Dark block | Solarized Light block |
| fzf | Solarized Dark line | Solarized Light line |
| bat | `Solarized (dark)` | `Solarized (light)` |
| VS Code / Cursor | `Solarized Dark` (built in) | `Solarized Light` (built in) |
| Sublime | `Packages/Color Scheme - Legacy/Solarized (Dark).tmTheme` | `Packages/Color Scheme - Legacy/Solarized (Light).tmTheme` |
| Codex TUI | `solarized-dark` | `solarized-light` |
| Codex app code theme | `solarized-dark` | `solarized-light` (`appearanceLightCodeThemeId`) |

Everforest Dark Medium (added 2026-12-21; tried and dropped 2026-11-24 as too muted at Medium, picked again 2026-12-21):

| App | Everforest Dark Medium |
|---|---|
| Ghostty | `Everforest Dark Med` (`Everforest Dark Hard` also built in) |
| Starship | `everforest_dark` |
| Zellij | `everforest-dark` (custom block) |
| lazygit | Everforest Dark block |
| fzf | Everforest Dark line |
| bat | `ansi` |
| VS Code / Cursor | `Everforest Dark` (ext `sainnhe.everforest`) |
| Sublime | `Everforest Dark.sublime-color-scheme` |
| Codex TUI | `everforest-dark` (custom: `codex/themes/everforest-dark.tmTheme`, converted from the Sublime scheme) |
| Codex app | code theme `everforest`; chrome from `codex/themes/everforest-dark.txt` |
| Claude app | mod `everforest-dark@dotfiles` (picker has no Everforest) |

The Codex app has Solarized code themes (user confirmed); the IDs follow its Shiki naming, so check the picker if one doesn't take.

Notes:
- The Codex app chrome strings live in `codex/themes/<theme>.txt` (`codex-theme-v1:<JSON>`); the same accent/ink/surface go in `~/.codex/config.toml`. Files exist for Mocha, Rosé Pine, TN Night and TN Storm; build others from the theme's official palette. `codeThemeId` must be a Codex built-in.
- Codex TUI built-ins (v0.162): base16 variants, catppuccin-frappe/latte/macchiato/mocha, dracula, gruvbox, monokai, one-half, solarized, zenburn and a few others. Anything else is a `.tmTheme` in `~/.codex/themes/<name>.tmTheme`, kept in `codex/themes/` and symlinked by `setup.sh`. `scripts/scheme2tm.py <in.sublime-color-scheme> <out.tmTheme>` converts a Sublime scheme; existing `.tmTheme` files (Sublime TokyoNight) can be symlinked directly. A bad name only shows as a warning (F2 in the TUI), so ask the user to check it.

## Light themes

Solarized Light is the only light theme. Switching to or from it also means:
- The user may need macOS Appearance set to Light; the Claude app and the Codex app follow it.
- Claude app: set the **light** Code theme dropdown (`Solarized Light`), not the dark one.
- Codex app: set `appearanceLightCodeThemeId` and `[desktop.appearanceLightChromeTheme]`, or `appearanceTheme = "light"`.
- VS Code has `window.autoDetectColorScheme` off, so `workbench.colorTheme` alone decides.

## User does by hand

Print these with the target's values; they can't be set from files.

- **Claude app** → Settings → Appearance → dark Code theme. Picker values: Mocha/Macchiato → `Catppuccin Mocha` (no Macchiato), Rosé Pine/Moon → `Rosé Pine` (no Moon), TN Night/Storm → `Tokyo Night`, Kanagawa Dragon → no Kanagawa; `Vitesse Dark` was the closest pick before, Dracula Soft → `Dracula Soft`, Solarized → `Solarized Dark` / `Solarized Light` (light dropdown). Mods in `claude/mods/` stay off (user prefers the stock chrome); they override this picker if enabled. Exception (2026-12-21): the user now wants the app chrome to follow the theme, so the active theme's mod is enabled if it has one (none on now: Rosé Pine). Rosé Pine: use the built-in picker theme with all mods off; do not build a mod for it (user correction, 2026-12-23). When switching, `claude plugin disable` the old mod and `claude plugin enable` the new one (if it exists), then the app repaints on its next in-app session start.
- **Slack** → Preferences → Themes → Custom theme, paste:
  - Rosé Pine: `#191724,#191724,#2a2837,#9ccfd8,#211f2d,#e0def4,#f6c177,#31748f,#191724,#c4a7e7`
  - Rosé Pine Moon: `#232136,#232136,#312f44,#9ccfd8,#2a283d,#e0def4,#f6c177,#3e8fb0,#232136,#c4a7e7`
  - TN Night: `#15161e,#292e42,#bb9af7,#283457`
  - TN Storm: `#1d202f,#292e42,#bb9af7,#2e3c64`
  - Others: look up the official port (catppuccin/slack, dracula/slack) and add the string here.
- **Restart/reload**: Ghostty reloads with Cmd+Shift+, ; new shells pick up fzf/bat; Zellij and Codex TUI need a new session; VS Code/Cursor/Sublime apply live; quit and reopen the Codex app.

## Filling a gap

1. Prefer an official port (the theme's GitHub org, e.g. catppuccin/lazygit, catppuccin/fzf, rose-pine/*, folke/tokyonight.nvim `extras/`). Fetch it, credit it in a comment like the existing ones (`# # Name (source, license)`).
2. No port: build it from the theme's official palette, matching the existing entries' structure.
3. Add the new option as a commented line/block next to the others, then fill the cell in this table.
4. New Sublime scheme files and Codex `.tmTheme` files need a symlink line in `setup.sh`.

## Gotchas

- `code` on PATH is Cursor's CLI; install VS Code extensions with the VS Code app's own binary. Extension lists: `vscode/extensions.*.txt`.
- macOS Increase Contrast is on. VS Code has `"window.autoDetectHighContrast": false` so `workbench.colorTheme` wins; without it VS Code shows `workbench.preferredHighContrastColorTheme` instead. Cursor's settings have the same high-contrast lines but no such override.
- The user dislikes strongly purple palettes and harsh contrast; don't suggest Gruvbox, Everforest or Ayu.
