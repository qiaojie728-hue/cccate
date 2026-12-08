# K-POP PLANET｜網站資料包

一個全新設計的 K-POP 粉絲收藏網站，包含藝人探索、專輯清單、歌單靈感與我的最愛。

## ZIP 內的四個檔案

| 檔案 | 用途 |
|---|---|
| `index.html` | 網站本體，含版面、互動搜尋、分類、收藏與藝人資料視窗 |
| `kpop_data.json` | 網站讀取的資料包，可自行新增團體、成員、專輯和歌單 |
| `kpop_database.sql` | SQLite 資料庫結構與範例資料 |
| `README.md` | 使用說明與資料格式簡介 |

## 如何開啟網站

網站會透過瀏覽器讀取同資料夾中的 JSON。請不要直接雙擊 HTML（部分瀏覽器會阻擋本機檔案讀取）。

1. 解壓縮 ZIP。
2. 確認四個檔案放在同一個資料夾。
3. 在該資料夾開啟終端機／命令提示字元。
4. 輸入：

   ```bash
   python -m http.server 8000
   ```

5. 在瀏覽器開啟 `http://localhost:8000`。

停止伺服器可在終端機按 `Ctrl + C`。

## 網站功能

- **藝人探索：** 以團體名稱、公司或成員搜尋；可依男團／女團分類及排序。
- **藝人資料：** 點選「查看資料」查看簡介、出道日期、公司、成員與代表專輯。
- **我的最愛：** 點選愛心收藏團體；收藏存在目前瀏覽器的 localStorage。
- **專輯收藏：** 顯示 JSON 中的專輯資料。
- **歌單靈感：** 顯示不同心情的歌單主題。

## 如何新增資料

編輯 `kpop_data.json`。藝人資料範例：

```json
{
  "id": 7,
  "name": "團體名稱",
  "category": "Boy Group",
  "debut": "2024-01-01",
  "company": "經紀公司",
  "members": ["成員 A", "成員 B"],
  "genres": ["K-pop", "Pop"],
  "color": "#a78bfa",
  "bio": "團體簡介",
  "featured_release": "代表作品"
}
```

將新物件加到 `artists` 陣列，並確認 `id` 不重複。`category` 建議使用 `Boy Group` 或 `Girl Group`，才能正確使用網站分類器。JSON 最後一筆物件後面不要加逗號。

專輯資料需使用既有藝人 `id`：

```json
{"id": 106, "artist_id": 7, "title": "專輯名稱", "year": 2024, "type": "Mini Album"}
```

## SQL 資料庫

使用 SQLite 執行：

```bash
sqlite3 kpop_planet.db < kpop_database.sql
```

資料表包含 `artists`、`artist_members`、`albums`、`playlists`、`playlist_tracks`。SQL 是獨立的資料庫範例；目前前端網站直接讀取 JSON，不會自動連線到 SQL 資料庫。

## 備註

- 本專案是可自行修改的粉絲網站示範，不代表任何藝人或經紀公司官方立場。
- 範例資料僅作為網站起始內容；正式公開前請自行核對最新團體資訊、出道日期與作品資料。
- 網站目前不含登入、雲端同步、後端管理或即時音樂播放功能。
