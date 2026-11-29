# BrowserQuest 本地运行说明（作业-5：克隆并运行一个 GitHub 项目）

- 项目地址：<https://github.com/absolve/BrowserQuestOriginal>
- 已克隆版本：`96b03dd`（2026-07-03，分支 `master`）
- 项目类型：HTML5 + JavaScript 多人在线 2D 网页游戏（Node.js 服务端 + 浏览器客户端，Socket.IO 通信）

本目录是一个**开箱即用**的完整副本：源码、依赖（`node_modules`）、便携版 Node 运行时（`runtime/`）都已就位，
不需要另外安装 Node.js / npm，直接运行即可。

---

## 一、最快启动方式（推荐）

双击本目录下的 **`启动游戏.bat`**。

它会自动：

1. 用 `runtime/node.exe` 启动游戏服务端（`server/js/main.js`，端口 **8000**）；
2. 启动客户端静态网页服务（`tools/serve-client.js`，端口 **8080**）；
3. 打开浏览器访问 <http://localhost:8080/index.html>。

在输入框里填一个角色名 → 点 **PLAY** → 进入游戏（左键移动/攻击，回车聊天）。
关掉两个黑色命令行窗口即停止服务。

## 二、在 VS Code 里运行

1. 用 VS Code 打开 **本文件夹**（`文件 → 打开文件夹`）。
2. 左侧「运行和调试」面板选择 **`①+② 一键启动（服务端 + 客户端）`**，按 `F5`；
   或者在「终端」里分别执行：
   ```bat
   runtime\node.exe server\js\main.js
   runtime\node.exe tools\serve-client.js
   ```
3. 浏览器打开 <http://localhost:8080/index.html>。

> 如果本机已自行安装 Node.js（≥ 18），把上面的 `runtime\node.exe` 换成 `node` 也可以。

## 三、目录结构

```
BrowserQuestOriginal/
├─ 启动游戏.bat            ← 双击即运行
├─ runtime/                ← 便携版 Node 24.21.0 + npm（免安装）
├─ server/                 ← 游戏服务端（世界、玩家、怪物、地图逻辑）
├─ client/                 ← 浏览器客户端（Canvas 渲染、资源、配置）
│   └─ config/             ← 已补好 config_local.json / config_build.json
├─ shared/                 ← 客户端与服务端共用的消息协议定义
├─ tools/serve-client.js   ← 客户端静态文件服务器（8080）
├─ node_modules/           ← 已安装好的依赖
└─ 截图/                   ← 本地运行实拍截图
```

## 四、运行结果（本机实测）

| 截图 | 说明 |
| --- | --- |
| `截图/01-启动界面.png` | 客户端页面正常加载，出现角色创建界面 |
| `截图/02-进入游戏.png` | 创建角色 `Hero` 后成功进入世界，HUD 显示 `1 player` |
| `截图/03-第二个玩家.png` | 第二个浏览器窗口创建角色 `Mage` 进入同一世界 |
| `截图/04-两人同时在线.png` | 第一个窗口 HUD 变为 `2 players`，说明 Socket.IO 联机正常 |

服务端日志同时输出：

```
listening on *:8000
a user connected
Hero has joined world1
Updating population: 1 1
```

## 五、遇到问题时

| 现象 | 处理办法 |
| --- | --- |
| 页面一直停在 `waiting...` | 检查服务端窗口是否在 8000 端口启动成功；`client/config/config_local.json` 的 `host` 应为 `localhost`、`port` 为 `8000` |
| `Error: listen EADDRINUSE` | 端口被占用：关掉原来的服务窗口，或改 `server/config.json` 的 `port` / 环境变量 `PORT`（客户端）后同步修改 `client/config/config_local.json` |
| 页面 404 / 打不开 | 必须通过 <http://localhost:8080> 访问，直接双击 `client/index.html` 会因浏览器限制无法加载模块 |
| 依赖丢失（`node_modules` 被删） | 在终端执行 `runtime\npm.cmd install --registry=https://registry.npmmirror.com` |
| 没有声音 | 浏览器要求先有用户交互才允许播放音频，进入游戏后点一下页面即可；无音频设备时不影响游戏逻辑 |

## 六、说明

- 本项目代码遵循 MPL 2.0（代码）/ CC-BY-SA 3.0（素材），仅用于课程作业演示。
- 为保证"克隆下来即可运行"，本目录额外补充了 `client/config/config_local.json`、`client/config/config_build.json`
  （仓库只提供了 `*-dist` 模板，缺失时客户端会因 404 而卡在 `waiting...`），并附带便携 Node 运行时与启动脚本。
