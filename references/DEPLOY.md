---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: f5819bebc2755494ab3b642f16e8a7e5_dca93bb6facb11f1b0e9525400dc9a98
    ReservedCode1: QjMdHhsPN0eRsJMODsPtWHWwkqRthKJGdgP4x/UZB42VNg/WCbKQTOGer98MZsJa7qvCkmdNDkqZr39pRItNjNJ6oRbkg03GZqSeTnI+elOO+Hk9UrtmPC96jAoMciGQNULEgDdTuOmHYdE1VbS/faL6wVh0DgT4rX5vrE9IofrPbOvBmpaFJH5DT94=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: f5819bebc2755494ab3b642f16e8a7e5_dca93bb6facb11f1b0e9525400dc9a98
    ReservedCode2: QjMdHhsPN0eRsJMODsPtWHWwkqRthKJGdgP4x/UZB42VNg/WCbKQTOGer98MZsJa7qvCkmdNDkqZr39pRItNjNJ6oRbkg03GZqSeTnI+elOO+Hk9UrtmPC96jAoMciGQNULEgDdTuOmHYdE1VbS/faL6wVh0DgT4rX5vrE9IofrPbOvBmpaFJH5DT94=
---

# 部署与原址更新指南

## 1. 包内容要求

生产部署必须使用完整静态包，根目录直接含 `index.html`：

```
index.html
_headers
assets/scene-v36.js
assets/music-v36.mp3
```

**禁止**：
- 只上传 `index.html`（缺 JS 与音乐，页面不可用）。
- 把 ZIP 本身当作可访问的根文件。
- 用单文件 Portable HTML 作生产部署（本地预览版，内嵌音乐，首屏网络表现更差）。

## 2. Cloudflare Pages 新建

| 步骤 | 操作 |
|---|---|
| 1 | Dashboard → Workers & Pages → Create → Pages → Upload assets |
| 2 | 项目名 = 子域名前缀，创建后不可改，先定短名 |
| 3 | 上传目录或 ZIP |
| 4 | 记录部署成功状态与专属 `<hash>.pages.dev` 地址 |

## 3. Cloudflare Pages 原址更新

目标是"换版本、不换地址"，已分享的链接必须继续可用。

1. 进入既有项目（例如关联 `xxx.pages.dev` 的那个），确认不是别的项目。
2. Deployments → 新 Production Deployment → 上传新版本完整包。
3. Git 集成项目：沿用原构建链路，不改部署类型、不覆盖其他文件、不动 DNS。
4. 部署成功即生效于原域名；旧部署保留在历史，可回滚。
5. 登录、验证码、付费、域名与特殊权限交由用户完成。

**禁止**：删除现有项目、新建第二个生产项目替代、修改 DNS、顺带改动其它站点。

## 4. 缓存策略（_headers）

```
/index.html
  Cache-Control: no-cache

/assets/*
  Cache-Control: public, max-age=31536000, immutable
```

要点：
- HTML 每次重新验证，保证发版即生效。
- 资产用版本化文件名（`scene-v36.js`），配长效缓存；**每次更新必须改名**，否则用户拿到旧文件。
- 音乐同样版本化，但通过点击 OPEN 后才请求，避免占用首屏带宽。

## 5. 验收流程

**首屏时序**（DevTools → Network → Disable cache，停在 OPEN 前）
- 仅 HTML + 场景 JS 两个主请求（favicon 自动请求可忽略）。
- 音乐请求数应为 0；点击 OPEN 后才出现音乐请求。

**资源与缓存**
- `/assets/scene-v36.js` → 200，`application/javascript`。
- `/assets/music-v36.mp3` → 200，`audio/mpeg`，字节数与包内一致。
- HTML 响应头 `no-cache`；资产响应头 `max-age=31536000, immutable`。

**视觉与交互**
- 进场花字、OPEN 按钮、署名（50% 透明度）。
- 右上仅有缩放百分比；滚轮/双指缩放有效，点击百分比复位 100%。
- 9 种主题切换、烟花与 01 音效、飘雪、流星、重播、分享面板、中文姓名输入。

**真机**
- iPhone / Android 各一台 + 微信内置浏览器。
- 弱网下音乐可能略晚起播，确认仍能正常播放。
- 不得用模拟器数据宣称真机速度。

## 6. 回滚

使用 Cloudflare Pages 既有部署历史，回滚到已知可用版本。**不要删除项目**，删除即失去历史与域名绑定。
*（内容由AI生成，仅供参考）*
