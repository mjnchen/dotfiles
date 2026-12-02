// Personal overrides, appended after Betterfox's user.js by firefox/betterfox.sh.
// A user_pref here wins over the same pref in Betterfox.
// Ideas: https://github.com/yokoffing/Betterfox/wiki/Common-Overrides
//        https://github.com/yokoffing/Betterfox/wiki/Optional-Hardening
// Example:
//   user_pref("browser.startup.page", 3); // restore previous session on launch

// Ctrl+Tab cycles in recently-used order, so it skips old tabs that Auto Tab Discard unloaded
user_pref("browser.ctrlTab.sortByRecentlyUsed", true);
