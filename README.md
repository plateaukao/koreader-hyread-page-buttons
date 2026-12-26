# koreader-hyread-page-buttons

Custom [KOReader](https://github.com/koreader/koreader) `event_map.lua` that
enables the physical Page Up / Page Down buttons on **HyRead Gaze** e-readers
(tested on HyRead Gaze M08P, Android 14 / Haoqing ROM) without modifying or
rebuilding KOReader.

## Why the buttons don't work out of the box

On HyRead Gaze (Haoqing / Rockchip) Android ROMs, the side page-turn buttons
emit vendor-specific Android keycodes instead of standard AOSP keycodes:

| Button | Linux scancode (`gpio-keys`) | Android keycode |
|--------|------------------------------|-----------------|
| Page Up | `603` (`0x025b`) | `319` (`KEYCODE_HAOQING_PAGE_UP`) |
| Page Down | `604` (`0x025c`) | `320` (`KEYCODE_HAOQING_PAGE_DOWN`) |

Normal Android apps receive standard `VOLUME_UP`/`VOLUME_DOWN` or
`PAGE_UP`/`PAGE_DOWN` events because the ROM rewrites `319`/`320` inside
`DecorView.dispatchKeyEvent()`. KOReader uses `NativeActivity` (`AInputQueue`),
which reads raw `AInputEvent`s **before** `DecorView.dispatchKeyEvent()` runs,
so KOReader sees `319` and `320` directly and drops them because they are not in
its default Android keymap.

## Install

1. Download [`event_map.lua`](event_map.lua).
2. Copy it into KOReader's settings folder on your device:

   ```text
   /sdcard/koreader/settings/event_map.lua
   ```

   Or via `adb`:

   ```bash
   adb push event_map.lua /sdcard/koreader/settings/
   ```

3. Fully close and restart KOReader.

> **Already have a custom `event_map.lua`?** Merge the two `[319]` and `[320]`
> entries into your existing table instead of overwriting the file.

## Swapping button direction

Use KOReader's built-in setting:
**Top menu → Gear icon → Navigation → Physical buttons → Invert page turn buttons**

(Or swap `"LPgBack"` and `"LPgFwd"` inside `event_map.lua`.)

---

## 繁體中文安裝說明

修正 **HyRead Gaze**（已於 M08P / Android 14 實測）實體翻頁鍵在
**KOReader** 中無反應的問題，無需修改或重新編譯 KOReader APK。

### 原因說明

HyRead Gaze（Haoqing ROM）的實體翻頁鍵底層送出的是廠商自訂 keycode
`319`（`KEYCODE_HAOQING_PAGE_UP`）與 `320`（`KEYCODE_HAOQING_PAGE_DOWN`）。
一般 Android App 是透過系統修補過的 `DecorView.dispatchKeyEvent()` 把它們轉成
音量鍵或上下頁鍵；但 KOReader 使用 `NativeActivity` 直接讀取原生
`AInputQueue`，跳過了這層轉換，導致 `319`/`320` 未在預設按鍵表中而被忽略。

### 安裝步驟

1. 下載 [`event_map.lua`](event_map.lua)。
2. 複製到閱讀器內部儲存空間的 KOReader 設定資料夾：
   `/sdcard/koreader/settings/event_map.lua`
3. 完整關閉並重新啟動 KOReader 即可使用實體鍵翻頁。

若翻頁方向與習慣相反，可在 KOReader 中設定：
**上方選單 → 齒輪 → 導覽 → 實體按鍵 → 反轉翻頁鍵**。
