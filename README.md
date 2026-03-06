# 🦞 小龙虾急救中心 | OpenClaw Safety Kit

<p align="center">
  <strong>一键修复崩溃的小龙虾 | One-Click Fix for Crashed OpenClaw</strong><br>
  <em>预防备份 · 安全检查 · 一键恢复 · 守护你的AI助手</em>
</p>

<p align="center">
  <a href="./README_EN.md">English</a> | 简体中文
</p>

---

## 🚨 这是什么？| What is this?

**小龙虾急救中心**是一套专为 OpenClaw（小龙虾🦞）设计的系统保护工具集。

当小龙虾崩溃、无响应、或配置出错时，**双击桌面图标即可一键救活**！

**OpenClaw Safety Kit** is a system protection toolkit designed for OpenClaw (the 🦞 lobster).

When your OpenClaw crashes, becomes unresponsive, or has configuration errors, **double-click the desktop icon to revive it instantly**!

---

## 🎯 核心功能 | Core Features

### 🔒 预防机制 | Prevention

| 功能 | 说明 |
|------|------|
| **自动备份** | 任何配置变更前自动创建备份 |
| **安全检查** | 操作前7项安全检查，防止误操作 |
| **进度反馈** | 长时间操作显示实时进度条 |
| **安全执行** | 整合检查→备份→执行→验证全流程 |

### 🆘 急救机制 | Emergency Rescue

| 功能 | 说明 |
|------|------|
| **一键救活** | 双击桌面图标，自动修复崩溃的小龙虾 |
| **交互式救援** | 向导式恢复流程，一步步带你修复 |
| **系统诊断** | 10项健康检查，快速定位问题 |
| **紧急模式** | 重置到最小配置，确保能启动 |

---

## 🚀 快速开始 | Quick Start

### 安装 | Installation

```bash
git clone https://github.com/kamiwang777/openclaw-safety-kit.git
cd openclaw-safety-kit
./install.sh
```

### 日常使用 | Daily Usage

```bash
cd ~/.openclaw/workspace

# 执行高风险操作前（例如：切换模型）
./scripts/safety/safe_execute.sh model_change "your command"
```

### 小龙虾崩溃时 | When OpenClaw Crashes

**方式1：双击桌面图标（推荐）**

双击 `SaveKabot` 图标，自动启动修复流程

**方式2：终端执行**

```bash
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

然后按提示选择恢复方式：
- `[1]` 自动恢复 - 自动找到最新备份
- `[2]` 手动选择 - 从列表中选特定备份
- `[3]` 紧急模式 - 重置到最小配置

---

## 📦 项目结构 | Project Structure

```
openclaw-safety-kit/
├── 🆘 SAVE_ME.sh              # 一键救活入口
├── 📱 SaveKabot.app           # 桌面快捷方式（macOS）
├── 📁 scripts/
│   ├── 🔒 safety/             # 预防工具
│   │   ├── backup.sh          # 自动备份
│   │   ├── pre_check.sh       # 安全检查
│   │   └── safe_execute.sh    # 安全执行器
│   └── 🆘 emergency/          # 急救工具
│       ├── rescue.sh          # 交互式救援
│       └── doctor.sh          # 系统诊断
└── 📚 docs/                   # 完整文档
```

---

## 🆘 急救场景 | Emergency Scenarios

### 场景1：修改配置后无法启动
```bash
./SAVE_ME.sh
# 选择 [1] 自动恢复
```

### 场景2：切换模型后无响应
```bash
./SAVE_ME.sh
# 选择 [3] 紧急模式（重置到Kimi）
```

### 场景3：不确定什么问题
```bash
./scripts/emergency/doctor.sh
# 查看诊断报告
```

---

## ⚠️ 风险等级 | Risk Levels

| 操作类型 | 风险 | 保护 |
|---------|-----|------|
| 修改Gateway配置 | ⭐⭐⭐⭐⭐ | ✅ 备份 ✅ 检查 ✅ 进度 |
| 变更Agent模型 | ⭐⭐⭐⭐⭐ | ✅ 备份 ✅ 检查 ✅ 进度 |
| 更新OpenClaw | ⭐⭐⭐⭐⭐ | ✅ 备份 ✅ 检查 ✅ 进度 |
| 修改系统文件 | ⭐⭐⭐⭐ | ✅ 备份 ✅ 检查 ✅ 进度 |
| 重启服务 | ⭐⭐⭐ | ✅ 备份 ✅ 进度 |

---

## 🤝 贡献 | Contributing

欢迎提交Issue和PR！详见 [CONTRIBUTING.md](./CONTRIBUTING.md)

Issues and PRs are welcome! See [CONTRIBUTING.md](./CONTRIBUTING.md)

---

## 📄 许可证 | License

MIT License - 详见 [LICENSE](./LICENSE)

---

## 💡 致谢 | Credits

感谢OpenClaw社区和这个强大的AI助手平台。

**如果这个项目帮到了你，请给个 ⭐ Star！**

**If this project helps you, please give it a ⭐ Star!**

---

<p align="center">
  <strong>🦞 守护你的小龙虾 | Protect Your OpenClaw 🦞</strong>
</p>
