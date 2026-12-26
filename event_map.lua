-- HyRead Gaze (Haoqing / Rockchip ROM) hardware page-turn buttons for KOReader.
--
-- Copy this file to:
--   /sdcard/koreader/settings/event_map.lua
-- then fully close and restart KOReader.
--
-- Why this is needed:
-- HyRead Gaze's Android ROM maps the physical page-turn buttons (gpio-keys
-- scancodes 603/604) to vendor keycodes HAOQING_PAGE_UP (319) and
-- HAOQING_PAGE_DOWN (320). Standard Android apps receive VOLUME_UP/DOWN or
-- PAGE_UP/DOWN because the ROM rewrites 319/320 inside DecorView.dispatchKeyEvent(),
-- which KOReader's NativeActivity (AInputQueue) bypasses.

return {
    [319] = "LPgBack", -- HAOQING_PAGE_UP (scancode 603)
    [320] = "LPgFwd",  -- HAOQING_PAGE_DOWN (scancode 604)
}
