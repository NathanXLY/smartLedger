# smartLedger

本项目为鸿蒙系统单框架应用，前端采用 Vue 3，通过 ArkTS WebView 实现本地桥接，数据存储在本地 SQLite，并支持配置本地或局域网 LLM 地址作为自然语言记账入口。

## 目录结构

```
smartLedger/
├── apps/                       # 鸿蒙应用主工程
│   └── harmony/
│       └── entry/
│           └── src/main/
│               ├── ets/        # ArkTS 源码
│               │   ├── bridge/
│               │   ├── pages/
│               │   └── MainAbility.ets
│               └── resources/
│                   ├── base/profile/
│                   └── rawfile/
├── sql/                        # SQLite 初始化脚本
├── web/                        # Vue 3 前端
│   ├── src/
│   │   ├── components/
│   │   └── services/
│   └── index.html
├── scripts/                    # 项目脚本
└── package.json
```

## 主要模块说明

- `apps/harmony`: 鸿蒙应用本体，包含 ArkTS WebView 容器与桥接逻辑。
- `web`: Vue 3 前端工程，负责 UI 与自然语言记账交互。
- `sql`: SQLite 初始化与迁移脚本。
- `scripts`: 项目配置与打包脚本。
