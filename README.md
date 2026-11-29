# 程序设计作业-5 · GitHub 项目克隆与运行

> 课程：程序设计
> 作业要求：使用豆包智能体，克隆并运行一个 GitHub 项目
> 作业标准：可本地运行

---

## 一、所选项目

| 项目 | 内容 |
|---|---|
| 名称 | BrowserQuestOriginal |
| 仓库地址 | <https://github.com/absolve/BrowserQuestOriginal> |
| 项目类型 | HTML5 + JavaScript 多人在线 2D 网页游戏 |
| 技术架构 | Node.js 服务端（`server/`）+ 浏览器客户端（`client/`），Socket.IO 实时通信，Canvas 渲染 |
| 克隆版本 | `96b03dd`（分支 `master`） |
| 开源协议 | 代码 MPL 2.0 / 素材 CC-BY-SA 3.0 |

选择原因：本项目自带完整源码与素材，依赖可离线安装，克隆下来即可在本机跑起来，能完整验证「可本地运行」这一标准；同时它的多人联机部分可以直观证明服务端与客户端确实在通信，而不是只打开了一个静态页面。

---

## 二、运行环境

| 项 | 值 |
|---|---|
| 操作系统 | Windows 11 |
| Node.js | v24.21.0（项目内附带便携版 `runtime/node.exe`，免安装） |
| 浏览器 | Microsoft Edge / Chrome |
| 服务端口 | 服务端 `8000`，客户端静态服务 `8080` |

---

## 三、运行步骤

### 1. 克隆项目

```bash
git clone https://github.com/absolve/BrowserQuestOriginal.git
cd BrowserQuestOriginal
```

### 2. 安装依赖

```bash
npm install
```

> 国内网络建议加镜像：`npm install --registry=https://registry.npmmirror.com`

### 3. 补齐客户端配置（关键一步）

仓库只提供了 `client/config/config_local.json-dist` 模板，缺少正式文件时客户端会一直卡在 `waiting...`。复制一份并改名为：

```
client/config/config_local.json
```

内容：

```json
{
  "host": "localhost",
  "port": 8000
}
```

### 4. 启动服务端

```bash
node server/js/main.js
```

看到以下输出即表示启动成功：

```
Starting BrowserQuest game server...
World:world1 created (capacity: 200 players).
...
listening on *:8000
```

### 5. 启动客户端静态服务（另开一个终端）

```bash
node tools/serve-client.js
```

### 6. 浏览器访问

```
http://localhost:8080/index.html
```

输入角色名 → 点 **PLAY** → 进入游戏世界。

> 注意：**不能**直接双击 `client/index.html` 打开，浏览器的本地文件安全策略会导致模块与资源加载失败。

### 7. 操作方式

| 操作 | 按键 |
|---|---|
| 移动 / 攻击 | 鼠标左键点击目标位置 |
| 聊天 | 回车输入，回车发送 |
| 查看装备 / 背包 | 界面下方按钮 |

关闭两个命令行窗口即停止服务。

---

## 四、运行验证（本次实测）

| 验证项 | 命令 / 方式 | 结果 |
|---|---|---|
| 服务端监听 | 服务端启动日志 | `listening on *:8000`，成功创建 world1–world5 |
| Socket.IO 握手 | `GET http://localhost:8000/socket.io/?EIO=4&transport=polling` | `200`，返回 `{"sid":"...","upgrades":["websocket"],...}` |
| 客户端页面 | `GET http://localhost:8080/index.html` | `200`，17,126 字节 |
| 进入游戏 | 浏览器实际游玩 | 成功创建角色 `Hero`，HUD 显示 `1 player` |
| 多人联机 | 第二个浏览器窗口创建角色 `Mage` | HUD 变为 `2 players`，服务端日志输出 `Hero has joined world1` |

服务端日志片段：

```
listening on *:8000
a user connected
Hero has joined world1
Updating population: 1 1
```

---

## 五、运行截图

| 截图 | 说明 |
|---|---|
| ![启动界面](截图/01-启动界面.png) | 客户端页面正常加载，出现角色创建界面 |
| ![进入游戏](截图/02-进入游戏.png) | 创建角色 `Hero` 后进入世界，HUD 显示 `1 player` |
| ![第二个玩家](截图/03-第二个玩家.png) | 第二个窗口创建角色 `Mage` 进入同一世界 |
| ![两人同时在线](截图/04-两人同时在线.png) | 第一个窗口 HUD 变为 `2 players`，证明 Socket.IO 联机正常 |

---

## 六、遇到的问题与解决

| 问题 | 原因 | 解决 |
|---|---|---|
| 页面一直停在 `waiting...` | 缺少 `client/config/config_local.json`，仓库只给了 `-dist` 模板 | 复制模板并填入 `host: localhost`、`port: 8000` |
| `Error: listen EADDRINUSE` | 8000 端口被上一次未退出的进程占用 | 关闭旧的服务窗口，或改端口后同步修改客户端配置 |
| 页面 404 / 打不开 | 用 `file://` 方式直接打开了 `index.html` | 必须通过 `http://localhost:8080` 访问 |
| 没有声音 | 浏览器要求先有用户交互才允许播放 | 进入游戏后点一下页面 |
| `npm install` 很慢或失败 | 默认源在境外 | 使用 `--registry=https://registry.npmmirror.com` |

---

## 七、仓库内容

| 路径 | 说明 |
|---|---|
| `README.md` | 本文件：克隆与运行报告 |
| `源码/BrowserQuestOriginal/` | **克隆下来的完整源码**，473 个文件、79 个 `.js`，可在 GitHub 上逐行查看 |
| `作业-5-程序设计作业.pptx` | 作业说明幻灯片 |
| `截图/` | 本地实际运行的 4 张截图 |

源码部分与上游仓库 <https://github.com/absolve/BrowserQuestOriginal>（提交 `96b03dd`）内容一致，已逐文件做过 SHA-1 校验。

### 未纳入仓库的内容及原因

| 内容 | 原因 |
|---|---|
| `node_modules/` | 第三方依赖，可用 `npm install` 重新安装；体积大且不适合入库 |
| `runtime/` | 项目附带的便携版 Node（93 MB），超过 GitHub 单文件 100 MB 限制，也无需入库 |
| `godot-browser-quest/` | 上游附带的另一套 Godot 客户端重写工程，与网页版游戏的运行无关 |
| `tools/maps/tmx/map.tmx` | 64 MB 的 Godot 地图文件，超过 GitHub 单文件限制，网页版不使用 |

## 八、直接从本仓库运行

```bash
git clone https://github.com/jiudong380/programming-homework-5.git
cd "programming-homework-5/源码/BrowserQuestOriginal"
npm install --registry=https://registry.npmmirror.com
```

然后按第三节第 4–6 步启动（`node server/js/main.js` + `node tools/serve-client.js`，浏览器打开 `http://localhost:8080/index.html`）。

> 仓库内已包含 `client/config/config_local.json`（`host: localhost`、`port: 8000`），所以**不需要**再做第三节第 3 步的配置复制。
