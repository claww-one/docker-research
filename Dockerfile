# 使用 Nginx 作為基礎映像檔 (一個成熟且輕量的網頁伺服器)
FROM nginx:alpine

# 將本地的 index.html 複製到容器內的指定路徑
# Nginx 預設的網頁根目錄在 /usr/share/nginx/html
COPY index.html /usr/share/nginx/html/index.html

# 曝露 80 埠口
EXPOSE 80

# 啟動 Nginx 並保持前景執行 (Docker 容器的標準做法)
CMD ["nginx", "-g", "daemon off;"]
