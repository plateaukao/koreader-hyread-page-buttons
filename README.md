# koreader-hyread-page-buttons

提供給 **HyRead Gaze** 電子書閱讀器使用的 [KOReader](https://github.com/koreader/koreader)
自訂按鍵對應檔（`event_map.lua`），無需修改或重新編譯 KOReader APK，即可讓側邊實體上下翻頁鍵正常運作。

已於 **HyRead Gaze M08P**（Android 14 / Haoqing ROM）實測可用。

## 安裝方式

1. 下載本專案的 [`event_map.lua`](event_map.lua)（點開檔案後按右上角 **Download raw file**）。
2. 將檔案複製到閱讀器內部儲存空間的 KOReader 設定資料夾：

   ```text
   /sdcard/koreader/settings/event_map.lua
   ```

   （若使用電腦透過 ADB 推送：）

   ```bash
   adb push event_map.lua /sdcard/koreader/settings/
   ```

3. **完整關閉並重新啟動 KOReader**，即可使用實體鍵翻頁。

> **注意**：如果你的 `/sdcard/koreader/settings/` 裡原本就已經有自訂的 `event_map.lua`，請把 `[319]` 與 `[320]` 這兩行合併進原本的檔案，不要直接覆蓋。

## 調整翻頁鍵方向

如果按鍵上下頁方向與你的握持習慣相反，可直接在 KOReader 中切換，不需改檔：

**上方選單 → 齒輪圖示（設定）→ 導覽 → 實體按鍵 → 反轉翻頁鍵**

也可以直接編輯 `event_map.lua`，將 `"LPgBack"` 與 `"LPgFwd"` 對調。

## 為什麼原本實體鍵在 KOReader 裡沒反應？

HyRead Gaze（Haoqing / Rockchip）系統的側邊實體翻頁鍵，在系統底層送出的是廠商自訂的 Android keycode，而不是標準 AOSP 鍵碼：

| 實體按鍵 | Linux scancode（`gpio-keys`） | Android keycode |
|----------|-------------------------------|-----------------|
| 上一頁 | `603`（`0x025b`） | `319`（`KEYCODE_HAOQING_PAGE_UP`） |
| 下一頁 | `604`（`0x025c`） | `320`（`KEYCODE_HAOQING_PAGE_DOWN`） |

一般的 Android App（包含 HyRead 內建軟體、EinkBro，甚至 KOReader 內建的相容性測試畫面）之所以能收到正常的音量鍵或翻頁鍵，是因為廠商在系統層的 `DecorView.dispatchKeyEvent()` 裡把 `319` / `320` 轉成標準的 `VOLUME_UP/DOWN`（`24`/`25`）或 `PAGE_UP/DOWN`（`92`/`93`）。

但 KOReader 主程式採用 Android 的 `NativeActivity`，直接從底層 `AInputQueue` 攔截按鍵事件，跳過了 `DecorView.dispatchKeyEvent()` 的轉換流程；因此 KOReader 收到的是原始的 `319` 與 `320`，因為這兩個鍵碼不在預設按鍵表內而被直接忽略。

透過 KOReader 內建支援的使用者自訂 `event_map.lua` 將 `319` / `320` 對應為 `LPgBack` / `LPgFwd`，即可直接解決問題，同時保留 KOReader 本身的旋轉自動切換與反轉按鍵功能。
