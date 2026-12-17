# ============================================================
#  丢丢 - 极简部署镜像（预构建产物直跑，无需任何构建/安装）
#  使用：GitHub 上传本目录内容 → Render New Blueprint
# ============================================================
FROM node:22-alpine
ENV NODE_ENV=production
WORKDIR /app
COPY package.json ./
COPY server.js ./
COPY client ./client
EXPOSE 5000
CMD ["node", "server.js"]