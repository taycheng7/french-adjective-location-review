# 法文複習 app

法文練習網頁，解釋可以切換繁體中文或英文。不用安裝，雙擊 app 的 HTML 檔就能在瀏覽器打開。

## 檔案

| 檔案 | 內容 |
|---|---|
| `法文副詞形容詞位子.html` | 副詞和形容詞語序的互動 app |
| `法文副詞形容詞位子.json` | 上面那個 app 的規則、實驗室資料和 48 題題庫 |
| `config.js` | 雲端紀錄的設定，留空就不顯示登入 |
| `supabase.sql` | 建立資料表和權限 |
| `設定教學.md` | 怎麼用 Vercel 和 Supabase 讓同學登入 |
| `index.html` | 網站首頁，自動轉到副詞形容詞 app |

## 法文副詞形容詞位子

重點：副詞的位子會隨時態改變，形容詞的位子不會。

- **中英切換**：右上角的按鈕可以隨時切換解釋的語言，下次打開會記得。
- **實驗室**：切換時態、副詞和否定句，看副詞移到哪裡。
- **練習**：分成副詞、形容詞、換時態與意思三類，每輪最多 10 題。
- **錯題**：答錯的題目會留下來，答對後移除。
- **我的進度**：各類做過幾題、答對幾題，也可以刪除紀錄。沒登入時，紀錄只存在同一個瀏覽器，清除瀏覽資料就會消失。設定好雲端後，可以用 Google 登入，換裝置也看得到。
- **規則**：時態表、BAGS、換位子會變意思的形容詞。

「唸出來」使用裝置內建的語音。如果發音不像法文，請先在系統設定安裝法文語音。

字型從 Google Fonts 載入。沒有網路時會改用系統字型，其他功能照常。

## JSON 格式

| 欄位 | 內容 |
|---|---|
| `adverbs` | 副詞規則：各時態的位子、短副詞、例外、否定句 |
| `adjectives` | 形容詞規則：名詞後、BAGS、être 後、意思改變 |
| `comparison` | 現在、過去、未來三句對照 |
| `lab` | 實驗室用的動詞變化和副詞 |
| `questions` | 48 題題庫 |

中文欄位的英文版放在同名加 `_en` 的欄位，例如 `explanation` 和 `explanation_en`。例句的中英文是 `zh` 和 `en`。

題目有兩種 `type`：

**`placement`**：把 `word` 放進句子。在 `template` 裡，`*` 是正確的空格，`|` 是錯誤的空格。`answers` 列出所有正確的完整句子。

```json
{
  "id": "adv-02",
  "category": "adverb",
  "type": "placement",
  "word": "bien",
  "template": "| J'ai * dormi |.",
  "answers": ["J'ai bien dormi."],
  "translation": "我睡得很好",
  "translation_en": "I slept well",
  "explanation": "短副詞放在助動詞和過去分詞中間。",
  "explanation_en": "Short adverbs go between the auxiliary and the past participle."
}
```

**`choice`**：選擇題，有 `question`、`options`、`answer` 和 `explanation`。選項是中文的題目才有 `options_en` 和 `answer_en`，其他題的選項是法文句子。正解固定排在 `options` 的第一個，顯示前請先打亂順序。

App 不會讀取這個 JSON，題庫直接寫在 HTML 裡。只改 JSON 不會改變 app。
