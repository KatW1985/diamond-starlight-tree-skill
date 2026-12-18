---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: f5819bebc2755494ab3b642f16e8a7e5_dc17dc48facb11f1b0e9525400dc9a98
    ReservedCode1: i+7WNXeKQlbeY34PZ04NPzj2h339vDEIQpJQ+JgZFojyg/mwPuxpB9di+AyA42BktGrWM326/hNSPoB3zZIWYpO6pVs7k5ELBlHleLINm6k9cDy4XqepF7QW29Sx5qE1K44gbkacSvI8NQpDC0oZHLZoVORbHITCe4b+ODHiS08Xc4VHdwo1wkPCjpk=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: f5819bebc2755494ab3b642f16e8a7e5_dc17dc48facb11f1b0e9525400dc9a98
    ReservedCode2: i+7WNXeKQlbeY34PZ04NPzj2h339vDEIQpJQ+JgZFojyg/mwPuxpB9di+AyA42BktGrWM326/hNSPoB3zZIWYpO6pVs7k5ELBlHleLINm6k9cDy4XqepF7QW29Sx5qE1K44gbkacSvI8NQpDC0oZHLZoVORbHITCe4b+ODHiS08Xc4VHdwo1wkPCjpk=
---

# 星钻圣诞树 · Diamond Starlight Tree

一个纯静态的单页互动圣诞树 / 新年问候页，附带一份可直接被 Agent 加载的 Skill 定义。

![status](https://img.shields.io/badge/version-V36-informational)
![license](https://img.shields.io/badge/license-MIT-green)

## 这是什么

- **作品本身**：`index.html` + `assets/scene-v36.js` + `assets/music-v36.mp3`，点击 OPEN 进场，9 种主题配色，烟花 / 飘雪 / 流星，缩放读数，重播与分享，支持中文姓名。
- **Agent Skill**：`SKILL.md` 描述何时以及如何部署、更新、定制这个页面，`references/DEPLOY.md` 给出 Cloudflare Pages 原址更新与验收清单。

## 快速开始

```bash
git clone <this-repo>
cd diamond-starlight-tree-skill

# 若 assets/ 或 index.html 缺失，从线上站点取回（默认读取公开部署地址）
bash scripts/fetch-assets.sh https://diamond-starlight-tree-v33.pages.dev

# 本地预览
python3 -m http.server 8080
# 打开 http://localhost:8080
```

部署：把 `index.html`、`_headers`、`assets/` 一起上传到静态托管（Cloudflare Pages 推荐 Direct Upload），根目录需直接含 `index.html`。详见 [`references/DEPLOY.md`](references/DEPLOY.md)。

## 目录

```
_headers                   # 缓存策略（HTML 重新验证，资产一年 immutable）
SKILL.md                   # Agent Skill 定义
references/DEPLOY.md       # 部署 · 原址更新 · 验收清单
scripts/fetch-assets.sh    # 取回站点大文件
LICENSE                    # MIT

# 执行 scripts/fetch-assets.sh 后生成：
index.html                 # 入口
assets/scene-v36.js        # 场景与粒子逻辑，版本化文件名
assets/music-v36.mp3       # 背景音乐，点击 OPEN 后才请求
```

> 仓库为轻量分发版，约 5 MB 的站点大文件未纳入版本库，避免仓库膨胀。克隆后执行 `bash scripts/fetch-assets.sh <线上站点地址>` 取回；也可用自己的 V36 部署包解压覆盖。

## 更新约定

`assets/` 下的文件名带版本号。每次发版必须同时做三件事：改资产文件名、改 `index.html` 引用、改 `_headers` 中路径。否则用户会命中旧缓存。

## 性能

| 指标 | 单文件版 | V36 拆分版 |
|---|---|---|
| 首屏所需（原始字节） | 8.62 MB | 3.12 MB（约 -64%） |
| 首屏所需（gzip 估算） | 5.68 MB | 1.52 MB（约 -73%） |
| 音乐 | 首屏内嵌 | 点击 OPEN 后 2.07 MB |

音乐由 256 kbps 重编码至 128 kbps，曲目不替换；开场视觉与粒子数量不变，移动端初始 DPR 自适应。

## 许可

MIT。原项目 [diamond-starlight-tree](https://github.com/Caleb-Freya) by Caleb-Freya，原版权 Copyright (c) 2026 Mian & ShenYan；V36 优化与部署配置由 Kat.W 维护。音乐来自 Pixabay，遵循其内容许可，请勿作为独立音频素材再分发。

## 致谢

原作者与所有让这个页面跑起来的人。
*（内容由AI生成，仅供参考）*
