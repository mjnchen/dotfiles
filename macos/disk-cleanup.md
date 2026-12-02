# Disk cleanup

Notes for freeing disk space on this Mac (460 GB disk). Last pass: 2026-12-02, from 14 GB free to 60 GB free.

## Tools

- `dust ~`: shows the biggest folders as a tree (`dust -d 2 ~/Library` to drill down).
- `ncdu ~/Projects`: browse interactively and delete with `d`.
- `docker system df`: Docker's own usage. The weekly `docker-prune` LaunchAgent clears the build cache and dangling images.

Both `dust` and `ncdu` are in the Brewfile. Without Full Disk Access they can't see some `~/Library` folders.

## Safe to clear (rebuilds on demand)

| What | Command |
|---|---|
| Go build + module cache | `go clean -cache -modcache` |
| uv (Python) cache | `uv cache clean` |
| Homebrew downloads | `brew cleanup --prune=all` |
| Docker build cache | `docker builder prune -f` |
| Trash | empty it, since deleted apps' data often lands there |

## Still to reclaim: maya workspaces

Kept on purpose for now (ws-1 to ws-4 may still be used). Measured 2026-12-02 across ws-1 to ws-4, about 25 GB that can be rebuilt without touching code:

| Folder | Size |
|---|---|
| `node_modules` | 9.8 GB |
| `.venv` | 7.7 GB |
| `dist` + `build` | 6.7 GB |
| `.next` | 0.7 GB |

Each workspace also holds several `athena-*` copies of about 1 GB each (11 in ws-4). Whole workspaces: ws-1 15 GB, ws-2 19 GB, ws-3 19 GB, ws-4 27 GB, ws-0 14 GB. Check `git status` before deleting any workspace or copy.

## Done on 2026-12-02

- Go and uv caches (about 15 GB).
- `Documents/Ubuntu 22.04.utm`, an unused UTM VM (14 GB).
- ws-4's Docker images, networks and volume from the OrbStack test.
- OrbStack uninstalled with its data (see the Docker section of the README).
- Cursor uninstalled, with its history archived first (below).

## Cursor: uninstalled, history archived

`setup.sh` skips Cursor's symlinks while it isn't installed. Its history is archived in `~/Archives` (local only, not in this repo):

- `cursor-user-2026-12-02.tar.zst`: `~/Library/Application Support/Cursor/User` (chat history, settings, agent data; 16 GB compressed to 1.8 GB)
- `cursor-dotcursor-2026-12-02.tar.zst`: `~/.cursor` without `extensions/` (chats, plans, projects)

To restore: install Cursor, launch it once, quit it, then:

```bash
zstd -dc ~/Archives/cursor-user-2026-12-02.tar.zst | tar -xf - -C ~/Library/Application\ Support/Cursor/
zstd -dc ~/Archives/cursor-dotcursor-2026-12-02.tar.zst | tar -xf - -C ~
```

Then re-run `./setup.sh` to restore the `cursor/` symlinks.
