<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./experiments/chalk-prism/brand-assets/github-profile-banner-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="./experiments/chalk-prism/brand-assets/github-profile-banner-light.png" />
  <img alt="Visual Playground — AfterFrame · Light Diffusion · TrackCrate" src="./experiments/chalk-prism/brand-assets/github-profile-banner-dark.png" width="100%" />
</picture>

# visual-playground

个人产品线的视觉设计实验场，用于在正式迁移到 **AfterFrame**、**Light Diffusion**、**TrackCrate** 及后续项目前，独立迭代图标风格、概念插画、Design Tokens、官网排版与 UI 重构样板。

所有实验按方向分目录管理，成熟后再按需抽离迁移回各自产品仓库。

## 实验目录

### `experiments/chalk-prism/` — 手绘粉笔 × 厚涂油画棒（第一套实验主题）
- **核心设计指南**：[DESIGN_GUIDE.md](./experiments/chalk-prism/DESIGN_GUIDE.md)（85/12/3 暗房色彩原则、浅色双媒介转译、v1.2 无框极简原则与 24 张插画落位表）
- **工程级 Design Tokens**：
  - [tokens/tokens.css](./experiments/chalk-prism/tokens/tokens.css)（React / Electron / Web 直接接入）
  - [tokens/ChalkPrismTokens.swift](./experiments/chalk-prism/tokens/ChalkPrismTokens.swift)（SwiftUI / macOS 原生直接接入）
- **交互原型（本地双击或静态服务直开，纯离线无外部依赖）**：
  - [index.html](./index.html) — 实验场总入口（无框极简画廊索引，支持素描纸 / 黑板即时切换）
  - [prototypes/vi-monograph.html](./experiments/chalk-prism/prototypes/vi-monograph.html) — **无框极简 VI 画册总览**（零卡片框、零边线、零胶囊，涵盖三款标志、双媒介拉帘、纯平色板、字阶、全套 24×2 插画与延展物料）
  - [prototypes/quiet-ui-review.html](./experiments/chalk-prism/prototypes/quiet-ui-review.html) — 无框极简 App UI 案例（v1.2）
  - [prototypes/website.html](./experiments/chalk-prism/prototypes/website.html) — 官网杂志画廊样板（整合 16 张概念插画 + 中英切换）
  - [prototypes/light-dark-compare.html](./experiments/chalk-prism/prototypes/light-dark-compare.html) — **浅色背景 & 双媒介对比实验室**（黑板粉笔 ↔ 素描纸炭笔实时拉帘 + 浅色 UI 案例 + AA 色板）
  - [prototypes/ui-refactor.html](./experiments/chalk-prism/prototypes/ui-refactor.html) — 三款 App UI 重构案例（工作态 / 空态 / AI 加载 / 组件库）
  - [prototypes/illustrations.html](./experiments/chalk-prism/prototypes/illustrations.html) — 全套 24×2（深色黑板 + 浅色素描纸）概念插画分类灯箱画廊
  - [prototypes/brand-assets.html](./experiments/chalk-prism/prototypes/brand-assets.html) — 9 张 GitHub 头图、社媒海报与 VI 总览板画廊
- **成品资产与工具**：
  - `icons/` — `AfterFrame`、`LightDiffusion`、`TrackCrate` 三套完整 `.icns` / `1024px` / `512px` / `.iconset` / 原画
  - `illustrations/` — 24 张深色黑板无字高清概念插画
  - `illustrations-light/` — 24 张浅色温润素描纸炭笔双生概念插画（与深色版像素级对齐）
  - `scripts/dark_to_sketchbook.swift` — 零依赖一键转换脚本，后续新画任何黑板概念图可秒出浅色素描纸双生版
  - `brand-assets/` — GitHub 个人主页明暗双版 Banner、三仓 OG 封面、社媒横/竖/方图与 VI 总板

## 本地快速预览

直接双击根目录 `index.html`，或者在仓库根目录起一个零依赖静态服务：

```sh
python3 -m http.server 8123
# 打开 http://localhost:8123
```

## 后续新增实验

新增下一套视觉探索时，直接在 `experiments/<theme-name>/` 下建目录并在根目录 `index.html` 追加卡片即可，各套实验互相隔离、互不污染。
