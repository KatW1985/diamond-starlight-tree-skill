---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: f5819bebc2755494ab3b642f16e8a7e5_db6e21b6facb11f1aa13525400ffa3eb
    ReservedCode1: R8jN1ItPU2GDt3n/MLgttQbWyKvfRLju9xpkIJirayt9moNjP1+JZZ+Mj/kJqGDfX0V2z8lxyYqV1jbCFH3BLL3gez72lEntRIeFRrt+weZmSc148OrR1prGjCwuIXFZKHstXiZBnGn/yce78FwLYY27jjQM8WQhV7zl+c+ynbfunN39kwCXCbEIR6U=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: f5819bebc2755494ab3b642f16e8a7e5_db6e21b6facb11f1aa13525400ffa3eb
    ReservedCode2: R8jN1ItPU2GDt3n/MLgttQbWyKvfRLju9xpkIJirayt9moNjP1+JZZ+Mj/kJqGDfX0V2z8lxyYqV1jbCFH3BLL3gez72lEntRIeFRrt+weZmSc148OrR1prGjCwuIXFZKHstXiZBnGn/yce78FwLYY27jjQM8WQhV7zl+c+ynbfunN39kwCXCbEIR6U=
---



# 星钻圣诞树 / Diamond Starlight Tree

单页互动圣诞树 / 新年问候页。整站为纯静态资源，无后端、无数据库，可直接部署到任何静态托管。

## 何时使用本技能

- 把这个页面部署到 Cloudflare Pages（新建或原址更新）或其他静态托管。
- 已有站点需要更新版本，但必须保留原域名与已发出的分享链接。
- 单文件版（Portable HTML，内嵌音乐与脚本）需要拆分为 HTML + 版本化资产，优化首屏。
- 需要调整主题色、音乐、署名、分享文案等定制项。

## 目录结构

```
index.html                 # 入口，引用 assets/scene-v36.js，不再内嵌音乐与场景代码（大资产，见下）
_headers                   # Cloudflare Pages 缓存策略
assets/
  scene-v36.js             # 场景与粒子逻辑（版本化文件名）
  music-v36.mp3            # 背景音乐，点击 OPEN 后才请求
scripts/fetch-assets.sh    # 取回 index.html 与 assets/ 下的二进制/大文件
references/DEPLOY.md       # 部署、原址更新与验收清单
```

> 本仓库为轻量分发版：`index.html`、`assets/scene-v36.js`、`assets/music-v36.mp3` 体积合计约 5 MB，未纳入版本库。克隆后先执行 `bash scripts/fetch-assets.sh <线上站点地址>` 取回，即可得到可部署的完整站点。若手上已有 V36 部署包，直接解压覆盖到仓库根目录亦可。

**关键原则**：`assets/` 下的文件名带版本号（如 `scene-v36.js`）。每次更新必须同时改名，否则旧缓存不会失效。

## 部署到 Cloudflare Pages

### 新建站点

1. Workers & Pages → Create → Pages → Upload assets（Direct Upload）。
2. 项目名即子域名前缀（`<name>.pages.dev`），**创建后无法修改**，务必先用短名。
3. 上传包含 `index.html` 的完整目录或 ZIP，根目录必须直接有 `index.html`。
4. 部署完成记录 `<hash>.<name>.pages.dev`（本次校验用）与 `<name>.pages.dev`（对外分享用）。

### 原址更新（保留域名与旧链接）

1. 进入现有项目 → Deployments → 新建 Production Deployment，上传新版本完整包。
2. 项目若为 Git 集成构建，遵循原构建方式，**不要**改成 Direct Upload、不要动其他 Git 文件、不要改 DNS。
3. 旧部署保留在历史中，可随时回滚，**不要删除项目**。
4. 登录、验证码、付费域名等交由用户处理。

详见 `references/DEPLOY.md`。

## 首屏优化要点

- **音乐不进首屏**：音乐请求必须绑定在 OPEN 点击之后，首次加载只请求 HTML + 场景 JS。
- **资产版本化 + 长效缓存**：`assets/*` 用 `public, max-age=31536000, immutable`，HTML 用 `no-cache` 重新验证。
- **移动端 DPR 自适应**：初始像素比按设备能力下调，避免弱机首帧卡顿。
- 参考体积：单文件版 HTML 8.62 MB；拆分后首次所需 HTML + JS 3.12 MB（原始字节，约 -64%），gzip 约 1.52 MB；音乐 2.07 MB 在点击后加载。

## 验收清单

- 隐私窗口首次访问：进场花字、`开启 OPEN`、左上署名（50% 透明度）正常。
- DevTools Network 禁用缓存：OPEN 前仅请求 HTML 与场景 JS（favicon 可忽略），无音乐请求；点击 OPEN 后音乐一次点击即播放。
- `/assets/scene-v36.js`、`/assets/music-v36.mp3` 均 200，MIME 正确（`application/javascript`、`audio/mpeg`）。
- 缓存头生效：HTML `no-cache`，`assets/*` 一年 immutable。
- 主场景右上仅显示缩放百分比；滚轮/双指缩放后点击百分比复位 100%。
- 9 种主题、烟花、01 音效、飘雪、流星、重播、分享面板、中文姓名输入逐项目视确认。
- 真机测试 iPhone / Android 与微信内置浏览器；弱网下音乐略晚开始属正常，确认仍能播放。

## 交互功能清单

- 进场：花字 + OPEN 按钮，点击后进入主场景并起播音乐。
- 主题：9 种 `data-theme` —— champagne、christmas、icegold、midnight、prism、rose、roseviolet、rubygold、silver。
- 效果：烟花（含 01 音效，音量已下调）、飘雪、流星。
- 视口：缩放百分比读数，点击复位 100%。
- 其他：重播、分享面板、中文姓名输入。

## 定制点

| 需求 | 改动位置 |
|---|---|
| 更换署名 | `index.html` 中 `Designed by ...` 文本 |
| 更换音乐 | 替换 `assets/music-*.mp3` 并同步改文件名与 `index.html` 引用；保持 128 kbps 左右可控制体积 |
| 更换主题配色 | `assets/scene-*.js` 中按 `data-theme` 映射的调色板 |
| 换版本号 | 资产文件名 + `index.html` 引用 + `_headers` 中的路径同步更新 |

## 许可与致谢

- 原项目：**diamond-starlight-tree** by [Caleb-Freya](https://github.com/Caleb-Freya)，MIT License。
- 原版权：Copyright (c) 2026 Mian & ShenYan。
- 本版本：V36（资产拆分、移动端 DPR 自适应、延迟加载音乐、缩放读数精简、署名 50% 透明度），维护者 Kat.W。
- 二次分发请保留 `LICENSE` 与署名，音乐请遵守其原始来源（Pixabay）许可，勿单独作为音乐素材再分发。
*（内容由AI生成，仅供参考）*
