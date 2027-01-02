# CLAUDE.md

法文初級課的複習 app。介面和解釋有繁體中文和英文，例句用法文。檔案說明和 JSON 格式見 `README.md`。

## 架構

- 每個 app 是單一 HTML 檔，CSS、JS、資料都在裡面。副詞形容詞 app 另外讀 `config.js`，讀不到或留空就是純本機模式。沒有建置步驟，也沒有套件。
- `法文副詞形容詞位子.html` 是資料的正本，JSON 是從它匯出的副本，app 不讀 JSON。改題目或規則時，兩個檔案要一起改。
- 這個 app 也有線上版：https://claude.ai/artifact/Ri4xE4hPFymKoBZu7k2qDv 。更新時沿用同一個 artifact，不要另建新的。只上傳 HTML（當作 `index.html`），不要上傳 `config.js`：artifact 會擋住 Supabase 連線。
- 給同學的版本：GitHub → Vercel 自動部署，Supabase 存紀錄，步驟在 `設定教學.md`。`index.html` 只負責轉址。

## `法文副詞形容詞位子.html` 的資料

- `T` 時態、`V` 動詞變化、`A` 實驗室的副詞、`Q` 題庫、`C` 練習分類。
- 填空題 `{id,c,w,s,z,y}`：類別、要放的字、句子、中文、解釋。`s` 裡 `*` 是對的空格，`|` 是錯的空格，可以有多個 `*`。
- 選擇題 `{id,c:'mix',q,o,y}`：`o` 的第一個是正解，顯示時會打亂。
- `id`（如 `adv-02`）在 HTML、JSON 和資料庫裡都一樣。已經用過的 id 不能改、不能重用，否則同學的紀錄會對錯題。新題用新編號。

## 中英文

- 任何新文字都要同時寫中文和英文。語言由 `lang` 決定，存在 localStorage 的 `fr-position-lang`，預設中文。
- HTML 的固定文字：標籤裡寫中文，英文放 `data-en`。有 `data-en` 的元素，內容會整個被換掉，所以裡面不要放需要保留狀態的元素。
- JS 的文字用 `tr(中文, 英文)`。有語言的畫面都要能由 `drawAll()` 重畫。
- 題目的英文在 `EN`，用題目 `id` 對應；用 `txt(q, 欄位)` 讀取。`o` 的順序要和 `Q` 一樣，第一個是正解。
- JSON 的英文欄位是同名加 `_en`。
- 測試時切到英文，確認沒有殘留中文。

## 進度與雲端

- `P` 是目前使用者的進度。錯題不另外存，由 `P[id].last === false` 算出來。
- 沒登入：localStorage `fr-position-progress`。舊的 `fr-position-miss` 會自動轉換。
- 登入後：每一答先進 localStorage 的 `fr-position-queue-<使用者 id>`，送到 `answers` 成功才移除，所以斷線不會遺失。`id` 是瀏覽器產生的 uuid，重送不會重複。
- 雲端請求都用 `run()` 排隊，一次只跑一個。不要在 `onAuthStateChange` 裡直接 await Supabase。
- 沒登入時的紀錄不會併入帳號，因為裝置可能是共用的。
- 權限靠 `supabase.sql` 的 RLS 和 GRANT。改資料表時兩個都要檢查，並測試第二個使用者看不到、改不了別人的資料。
- repo 和 `config.js` 裡只能有 publishable key，不能有 secret key 或 Google Client Secret。

## 法文內容

- 不要把文法上說得通的位子標成錯的。例如 *Il a lentement parlé* 也可以，所以那題沒有這個空格。
- *vraiment* 是 -ment 結尾，但放中間。
- 實驗室沒有 *déjà*，因為否定要改成 *pas encore*，不能直接套用 ne … pas。
- 形容詞要配合名詞的陰陽性和單複數。

## 修改時注意

- 顏色有固定意思：粉紅是副詞，綠色是形容詞。
- 淺色、深色主題和 375px 手機寬度都要能用，頁面不能左右捲動。
- 線上版不能用 `alert`、`confirm`、`window.print`，也不能從頁面觸發下載。
- 這台電腦的 Git Bash 找不到 Node，`python` 只是 Microsoft Store 的捷徑。要跑 JS 可以用瀏覽器或 Edge headless。
- 改完後在瀏覽器實際點過實驗室和練習再交付。
