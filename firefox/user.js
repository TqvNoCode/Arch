// Use the system's native file chooser and open apps (XDG Desktop Portal)
user_pref("widget.use-xdg-desktop-portal.file-picker", 1);
user_pref("widget.use-xdg-desktop-portal.mime-handler", 1);

// Hardware acceleration
// Force WebRender use GPU
user_pref("gfx.webrender.all", true);
user_pref("media.hardware-video-decoding.force-enabled", true);
user_pref("media.ffmpeg.vaapi.enabled", true);


// Turn off write cache into SSD, migirate to RAM
user_pref("browser.cache.disk.enable", false);
user_pref("browser.cache.memory.enable", true);
user_pref("browser.cache.memory.capacity", 1048576); // Max cache RAM = 1GB

// Reducing the frequency of writting session state to the SSD from 15 secs to 5 mins.
user_pref("browser.sessionstore.interval", 300000);

// Rendering the first frame immediately
user_pref("nglayout.initialpaint.delay", 0);


user_pref("middlemouse.paste", false);

user_pref("accessibility.typeaheadfind", false);
user_pref("accessibility.typeaheadfind.autostart", false);

// Always show real URL
user_pref("browser.urlbar.trimURLs", false);
user_pref("browser.urlbar.formatting.enabled", false);

// Allow firefox load file chrome/userChrome.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

user_pref("extensions.pocket.enabled", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
