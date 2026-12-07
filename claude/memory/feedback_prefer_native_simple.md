---
name: prefer-native-simple
description: "For macOS tidy-up asks, try built-in System Settings first; don't stack third-party tools/workarounds"
metadata:
  node_type: memory
  type: feedback
  originSessionId: abbf28d8-5e43-4fc2-b1bb-f40379fc07d8
  modified: 2026-12-07T21:11:48.653Z
---

When the user wants something "neater" (e.g. menu bar), offer the built-in macOS option first (System Settings → Menu Bar → "Allow in the Menu Bar" toggles, since macOS 26). On 2026-12-07 Ice → Thaw → hotkeys/spacing/URI scripting was called "useless... more complicated"; the native toggles fixed it.

**Why:** Goal is less complexity, not more tooling; each extra layer frustrated them.
**How to apply:** Lead with the simplest native fix; only suggest a third-party app if native can't do it, and don't chain workarounds (permission hacks, scripting) without asking.
