---
name: keep-claude-md-clean
description: "Don't add rules or preferences to the user's CLAUDE.md files; keep them clean"
metadata:
  node_type: memory
  type: feedback
  originSessionId: c770b925-6cb6-424a-a15b-1e311f1a95c2
  modified: 2026-12-18T00:21:45.213Z
---

Never append rules or preferences to the user's CLAUDE.md files (global `claude/CLAUDE.md` in dotfiles, symlinked to `~/.claude/CLAUDE.md`).

**Why:** On 2026-12-17 the user said "Only use superpowers when planning" as a description of their usage; I turned it into a CLAUDE.md rule, and they had me revert it, saying they want CLAUDE.md clean.

**How to apply:** When the user states a preference or habit, don't encode it in CLAUDE.md. If something seems worth persisting, ask first, and treat statements about how they work as context, not instructions.
