# 公路之王（B站 Toy）本地副本

源页面：https://www.bilibili.com/toy/8DkzedG4BWFyzXfX/
抓取时间：2026-12-04
作品：公路之王 ｜ 作者：二二QvQ ｜ toy_id：33315629557760 ｜ 版本目录：33315629557760-v27663

## 怎么打开

双击 `启动.cmd`（需要 Node.js），会自动起一个本地静态服务并打开浏览器；也可以手动：

```bash
node serve.mjs
# 然后访问 http://127.0.0.1:8765/
```

不要直接双击 index.html（file:// 协议下相对资源与音频会被浏览器拦），必须走 http。

## 目录

```
index.html          入口页面（已去掉“在顶层窗口时跳回线上”的那段跳转脚本）
assets/js/          游戏逻辑：drive.js（Three.js 主程序，1.5MB）、boot.js、toy-pc/toy-container/toy-follow/toy-fan.js
assets/css/         样式：boot.css、drive.css、toy-*.css
assets/images/      车辆 / 方向盘 / 灯光 / 摩托等 17 张图
assets/audio/       bgm.mp3（2.6MB 背景音乐）、horn.mp3（喇叭音效）
assets/vendor/      toy-sdk.js（原本从 s1.hdslb.com 加载，已下载到本地并改写引用）
meta/               poster.jpg / icon.png / share_icon.png（作品封面与图标）
toy-info.json       /x/toy/detail 接口返回的作品信息（标题、作者、PV、互动数等）
serve.mjs           零依赖静态服务器
```

## 剧情模式 / 粉丝助手（关注闸门已解除）

原版里「剧情模式」和「粉丝助手」都要先关注作者：点进去会调 `window.toy.getAuthorRelation()` 查关注状态，本地副本里根本没有宿主页面，查询永远失败，所以永远进不去。

本地副本的处理：`assets/js/toy-follow.js` 顶部加了一个开关

```js
window.RoadKingGateBypass = window.RoadKingGateBypass !== false;   // 默认 true = 跳过关注校验
```

`RoadKingToyStoryGate`（剧情模式）和 `RoadKingToyFanGate`（粉丝助手）在开头直接放行，`toy-fan.js` 里打开面板时也同步把 `fanAuthorized` 置为 true，五个功能（无敌驾驶、定速驾驶、极速模式、无人机常驻、掉头倒车）全部解锁可用。

想恢复成线上那种「必须关注」的行为：在 `index.html` 里把 `toy-follow.js` 的 `<script>` 前面插一行 `<script>window.RoadKingGateBypass=false;</script>` 即可（或直接把 toy-follow.js 第 3 行改成 `= false`）。

## 说明与限制

- 已做的改写有三处：删掉“如果不在 iframe 里就跳回 bilibili.com”的脚本；把 toy-sdk.js 的地址改成本地 `./assets/vendor/toy-sdk.js`；给“关注作者”闸门加了本地跳过开关（见下一节）。其余文件与线上逐字节一致（32 个文件全部做过哈希比对）。
- 离线可玩：游戏本体（Three.js 场景、车辆、音频）不依赖网络。
- 依赖线上能力的部分会失效：点赞/收藏、B站账号信息、联机模式（默认连 `room.vvclh.com` 或本地 4196 端口的自建房服务）、以及 toy-sdk 需要宿主 App/页面的桥接接口。单机游玩不受影响。
- 线上原页面在未登录时会被登录墙拦住（`__TOY_LOGIN_GATE__`，reason=watermark），这份副本不经过那层墙。
