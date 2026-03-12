# Docker 容器化基礎研究與實作指南

## 1. 研究目標
針對具備基礎電腦操作經驗、但對容器化技術 (Containerization) 完全陌生的對象，設計一套循序漸進的學習路徑與實作專案，使其能在 30 分鐘內建立並運行第一個自定義容器。

## 2. 核心概念 (給初學者的心法)

### A. 什麼是 Docker？
想像你在搬家。傳統方式是直接把家具塞進貨車，但家具大小不一，有些易碎，有些會互相碰撞損壞。
**Docker** 就像是標準規格的「集裝箱 (Containers)」：
- 不論裡面裝的是什麼（Python、Node.js、資料庫），集裝箱的外觀規格都是統一的。
- 只要有集裝箱，你可以在任何支援集裝箱的碼頭（Windows、Linux、macOS、雲端）快速卸貨並開始運作。

### B. 三大核心元件
1.  **映像檔 (Image)**：唯讀的「藍圖」。像是光碟片或安裝檔。
2.  **容器 (Container)**：根據映像檔執行起來的「實體」。像是遊戲光碟放入主機後運作的遊戲進程。
3.  **Docker Hub**：存放映像檔的雲端倉庫，像是「App Store」。

---

## 3. 實作教學：從零到一

### 第一步：環境準備
- 前往 [Docker Desktop 官網](https://www.docker.com/products/docker-desktop/) 下載並安裝。
- 安裝後開啟終端機 (Terminal/PowerShell)，輸入：
  ```bash
  docker --version
  ```
  *(出現版本號代表安裝成功。)*

### 第二步：運行第一個容器 (Hello World)
輸入以下指令，Docker 會自動從網路上下載映像檔並運行：
```bash
docker run hello-world
```
- **背後發生了什麼？** Docker 發現本地沒有 `hello-world` 映像檔，於是到 Hub 下載，接著啟動成容器，列印出訊息後自動結束。

### 第三步：建立自己的映像檔 (實戰專案)
假設我們有一個簡單的網頁。

1. **建立資料夾與檔案**：
   建立一個名為 `my-web-app` 的資料夾，裡面放入兩個檔案：
   - `index.html`:
     ```html
     <h1>Hello, 小丁! 這是我的第一個 Docker 網頁。</h1>
     ```
   - `Dockerfile` (注意檔名沒有副檔名)：
     ```dockerfile
     # 使用 Nginx 作為基礎映像檔 (一個成熟的網頁伺服器)
     FROM nginx:alpine
     
     # 將本地的 index.html 複製到容器內的指定路徑
     COPY index.html /usr/share/nginx/html/index.html
     ```

2. **建置 (Build)**：
   在該資料夾路徑下執行：
   ```bash
   docker build -t my-first-web .
   ```

3. **運行 (Run)**：
   ```bash
   docker run -d -p 8080:80 my-first-web
   ```
   - `-d`: 讓容器在背景執行。
   - `-p 8080:80`: 將電腦的 8080 埠口對接到容器內的 80 埠口。

4. **驗證**：
   打開瀏覽器輸入 `http://localhost:8080`，你應該能看到剛才寫的網頁！

---

## 4. 進階導向：Docker Compose (多容器管理)
當你需要網頁 + 資料庫時，手打指令會太累。我們會使用 `docker-compose.yml`：

```yaml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "8080:80"
  db:
    image: postgres:alpine
    environment:
      POSTGRES_PASSWORD: password
```
只需輸入 `docker-compose up`，整套系統就會一起動起來。

---

## 5. 蝦蝦的專業建議 (SiaSia's Tips) 🦞
- **保持輕量化**：盡量使用 `-alpine` 結尾的映像檔（如 `nginx:alpine`），體積更小，安全性更高。
- **不要在容器存資料**：容器是「拋棄式」的。重要資料請掛載 (Volumes) 到主機磁碟。
- **版本控制**：Dockerfile 務必跟隨程式碼一起進入 Git，這就是所謂的「基礎設施即程式碼 (IaC)」。
