// Personal overrides, appended after Betterfox's user.js by firefox/betterfox.sh.
// A user_pref here wins over the same pref in Betterfox.
// Ideas: https://github.com/yokoffing/Betterfox/wiki/Common-Overrides
//        https://github.com/yokoffing/Betterfox/wiki/Optional-Hardening
// Example:
//   user_pref("browser.startup.page", 3); // restore previous session on launch

// Ctrl+Tab cycles in recently-used order, so it skips old tabs that Auto Tab Discard unloaded
user_pref("browser.ctrlTab.sortByRecentlyUsed", true);

// Links from other apps (and page links that target a new window) open as a tab in the current window
user_pref("browser.link.open_newwindow", 3);
user_pref("browser.link.open_newwindow.override.external", 7);

// Restore the previous session on launch
user_pref("browser.startup.page", 3);
// Confirm before Cmd+Q or closing a window with several tabs
user_pref("browser.tabs.warnOnClose", true);
user_pref("browser.warnOnQuitShortcut", true);

// Zen UI: new-tab row only at the bottom of the sidebar (no + at the top); compact mode off at startup
user_pref("zen.view.show-newtab-button-top", false);
user_pref("zen.view.compact.enable-at-startup", false);


// Unload background tabs automatically when the system is low on memory
user_pref("browser.tabs.unloadOnLowMemory", true);


// Turn off Firefox's own DNS-over-HTTPS so lookups go through the system resolver (Cloudflare WARP/Gateway)
user_pref("network.trr.mode", 5);
