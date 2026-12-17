# 丢丢 · 一键部署包（完全不懂技术也能操作，约 10 分钟）

本文件夹是「丢丢」的**成品**，已经全部做好，你**不用写代码、不用学命令**，照着下面的步骤点鼠标就能得到永久链接。

> 用户可以用 **GitHub**（海外，配 Render 最顺）或 **Gitee 码云**（国内，访问快）存放代码，二选一即可。
> 上传文件时**务必用电脑 + Chrome/Edge 浏览器**，不要用手机浏览器（手机传大文件容易报错）。

---

## 一、准备 2 个账号（都免费）

| 账号 | 干什么用 | 怎么注册 |
|---|---|---|
| **GitHub 或 Gitee** | 存放丢丢代码 | GitHub: github.com → Sign up；Gitee: gitee.com → 注册 |
| **Render** | 把丢丢放到云端，生成链接 | 部署时用 GitHub 登录（Gitee 仓库则用"粘贴仓库地址"方式，见下） |
| **AI 密钥（LLM_API_KEY）** | 让丢丢能"思考回答" | 见「四、获取 AI 密钥」 |

> 提示：页面是英文的，遇到看不懂的地方，记住位置截图发我，我告诉你点哪里。

---

## 二、把丢丢上传到 GitHub / Gitee

### 用 GitHub（推荐，Render 一键连接最省事）
1. **解压本文件夹**：右键 `diudiu-upload.zip` → 全部解压缩 → 得到 `diudiu-upload` 文件夹
2. **在 GitHub 新建仓库**：登录后右上角 **+** → **New repository** → 名称填 `diudiu` → **不要**勾选 "Add a README file" → 点 **Create repository**
3. **上传文件**：进新页面后点 **uploading an existing file** → 把 `diudiu-upload` 文件夹**里面所有文件**拖进虚线框 → 等绿色对勾 → 点 **Commit changes**

### 用 Gitee 码云（国内快，跑 Render 需公开仓库）
1. **解压本文件夹**：右键 `diudiu-upload.zip` → 全部解压缩 → 得到 `diudiu-upload` 文件夹
2. **在 Gitee 新建仓库**：登录后右上角 **+** → **新建仓库** → 名称填 `diudiu` → **必须选择「公开」** → 创建
   - ⚠️ 若仓库已是新建的，在 Gitee 管理页把仓库设为**公开**（不然 Render 拉不到）
3. **上传文件**：进入仓库页面 → 「文件」→ 找到上传文件入口 → **在电脑上分批拖拽上传**（一次少传几个，先传 README、server.js、render.yaml 等小文件，再传 client 文件夹）→ 提交
   - ⚠️ Gitee 网页对手机和大文件支持差：**必须在电脑浏览器操作**；若提示"严重错误/无法处理"，说明文件太大或浏览器不兼容，请换电脑 + Chrome 重试，或改用 GitHub
   - server.js 较大（约 2.4MB），可单独传，传完等它成功再传下一个

---

## 三、在 Render 创建丢丢

### 用 GitHub 仓库（Blueprint 一键，推荐）
1. 打开 **render.com** → **Get Started** → 选 **GitHub** 登录（授权）
2. 右上角 **New** → **Blueprint** → 连接 GitHub 仓库 → 选 `diudiu` → **Apply**
3. 会自动进入服务页，**先别点最后的 Apply**，先做「四、填密钥」

### 用 Gitee 仓库（Public Git Repository 方式）
> Gitee 不被 Render 官方直接集成，改用「公开仓库地址」方式部署，步骤稍多但同样可行：
1. 打开 **render.com** → 注册/登录（可用 GitHub 账号登录，不代表代码放 GitHub）
2. 右上角 **New** → **Web Service**（注意不是 Blueprint）
3. 顶部标签选 **Public Git repository** → 在输入框粘贴你的 Gitee 仓库地址：
   `https://gitee.com/你的用户名/diudiu.git`（把「你的用户名」换成真实用户名）
4. 点 **Continue**，然后手动填下面几项：
   - **Language** 选 **Docker**（或 Runtime 选 Docker）
   - **Build Command** 留空；**Start Command** 留空
5. 在 **Environment** 区域填密钥（见下「四」），其中 **PORT = 5000**
6. 底部给服务起名 `diudiu` → 点 **Create Web Service** → 等待部署完成（3~5 分钟变 Live）

---

## 四、填 AI 密钥（只填这 1 个就够了）

1. **获取密钥**：打开扣子开放平台（coze.cn 登录后，右上角头像 → API 授权 / 令牌）或豆包开放平台，创建一个 API 令牌（Token），复制出来，形如 `pat_xxxxxxxx`
2. **回到 Render**：在服务页面的 **Environment** 区域，找到 `LLM_API_KEY` → 点 **Edit** → 把密钥粘贴进 Value 框 → Save
   - `BACKEND_URL`、`LLM_BASE_URL`、`LLM_MODEL_BASE_URL` **都不用填**（不填就是用最省事的同域模式）
3. 最后点服务页面底部的绿色 **Apply**（Blueprint）或 **Create Web Service**（Gitee 方式）开始部署

> 如果密钥是 coze.cn 的但聊天没反应，可再试：把 `LLM_BASE_URL` 也填上 `https://api.coze.cn`（可选，一般不用）

---

## 五、拿到你的永久链接

1. 部署完成后，Render 服务面板顶部会显示网址，形如 **`https://diudiu.onrender.com`**
2. 打开它：电脑、iPhone Safari、安卓浏览器都能直接打开使用
3. 把这个链接**复制到视频号评论区**即可，任何人复制到手机浏览器就能体验；**你关电脑也一直有效**

---

## 常见问题

| 现象 | 原因/解决 |
|---|---|
| Gitee 上传报"严重错误/无法处理" | 用手机浏览器或文件太大所致：**换电脑 + Chrome**、分批上传、先传小文件再传 server.js；仍不行就改用 GitHub |
| 打不开、一直转圈 | 免费档闲置 10~15 分钟会休眠，首次打开需等 30~60 秒唤醒；之后再开就秒开 |
| 聊天没反应 | 检查 `LLM_API_KEY` 是否填对、是否成功保存并重新部署 |
| 页面能看到但答不上来 | 尝试在 Environment 里再填 `LLM_BASE_URL` = `https://api.coze.cn` 后重新部署 |
| 想更新内容 | 把新版 zip 解压后，在 GitHub/Gitee 仓库里替换文件，Render 会自动重新部署 |

---

## 里面是什么（不想看可以不看）

| 文件/目录 | 作用 |
|---|---|
| `server.js` | 后端成品（已包含所有依赖，约 2.4MB） |
| `client/dist/` | 前端成品网页（24 个文件） |
| `Dockerfile` | 部署镜像配置（无需修改） |
| `render.yaml` | Render 一键建站配置（无需修改） |
| `package.json` | 启动脚本（无需修改） |