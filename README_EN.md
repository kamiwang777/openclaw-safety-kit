# 🦞 OpenClaw Safety Kit | One-Click Fix for Crashed OpenClaw

<p align="center">
  <strong>🦞 OpenClaw Emergency Center | 小龙虾急救中心</strong><br>
  <em>Preventive Backup · Safety Checks · One-Click Recovery</em><br>
  <em>预防备份 · 安全检查 · 一键恢复</em>
</p>

<p align="center">
  简体中文 | <a href="./README.md">English</a>
</p>

---

## 🚨 What is this?

**OpenClaw Emergency Center** is a system protection toolkit designed for OpenClaw (the 🦞 lobster).

When your OpenClaw crashes, becomes unresponsive, or has configuration errors, **double-click the desktop icon to revive it instantly!**

**小龙虾急救中心**是一套专为 OpenClaw（小龙虾🦞）设计的系统保护工具集。

当小龙虾崩溃、无响应、或配置出错时，**双击桌面图标即可一键救活**！

---

## 🎯 Core Features

### 🔒 Prevention

| Feature | Description |
|---------|-------------|
| **Auto Backup** | Automatic backup before any config changes |
| **Safety Checks** | 7 pre-operation safety checks |
| **Progress Display** | Real-time progress bar for long operations |
| **Safe Execution** | Integrated check→backup→execute→verify workflow |

### 🆘 Emergency Rescue

| Feature | Description |
|---------|-------------|
| **One-Click Recovery** | Double-click desktop icon to fix crashed OpenClaw |
| **Interactive Rescue** | Wizard-style recovery process |
| **System Diagnosis** | 10 health checks to locate issues |
| **Emergency Mode** | Reset to minimal working configuration |

---

## 🚀 Quick Start

### Installation

```bash
git clone https://github.com/kamiwang777/openclaw-safety-kit.git
cd openclaw-safety-kit
./install.sh
```

### Daily Usage

```bash
cd ~/.openclaw/workspace

# Before high-risk operations (e.g., model change)
./scripts/safety/safe_execute.sh model_change "your command"
```

### When OpenClaw Crashes

**Option 1: Double-click Desktop Icon (Recommended)**

Double-click the `SaveKabot` icon, and the recovery process starts automatically.

**Option 2: Terminal**

```bash
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

Then select recovery method:
- `[1]` Auto Recovery - Find latest backup automatically
- `[2]` Manual Select - Choose specific backup from list
- `[3]` Emergency Mode - Reset to minimal config

---

## 📦 Project Structure

```
openclaw-safety-kit/
├── 🆘 SAVE_ME.sh              # One-click recovery entry
├── 📱 SaveKabot.app           # Desktop shortcut (macOS)
├── 📁 scripts/
│   ├── 🔒 safety/             # Prevention tools
│   │   ├── backup.sh          # Auto backup
│   │   ├── pre_check.sh       # Safety checks
│   │   └── safe_execute.sh    # Safe executor
│   └── 🆘 emergency/          # Emergency tools
│       ├── rescue.sh          # Interactive rescue
│       └── doctor.sh          # System diagnosis
└── 📚 docs/                   # Documentation
```

---

## 🆘 Emergency Scenarios

### Scenario 1: Won't start after config change
```bash
./SAVE_ME.sh
# Select [1] Auto Recovery
```

### Scenario 2: Unresponsive after model switch
```bash
./SAVE_ME.sh
# Select [3] Emergency Mode (reset to Kimi)
```

### Scenario 3: Not sure what's wrong
```bash
./scripts/emergency/doctor.sh
# View diagnosis report
```

---

## ⚠️ Risk Levels

| Operation | Risk | Protection |
|-----------|------|------------|
| Modify Gateway Config | ⭐⭐⭐⭐⭐ | ✅ Backup ✅ Check ✅ Progress |
| Change Agent Model | ⭐⭐⭐⭐⭐ | ✅ Backup ✅ Check ✅ Progress |
| Update OpenClaw | ⭐⭐⭐⭐⭐ | ✅ Backup ✅ Check ✅ Progress |
| Modify System Files | ⭐⭐⭐⭐ | ✅ Backup ✅ Check ✅ Progress |
| Restart Service | ⭐⭐⭐ | ✅ Backup ✅ Progress |

---

## 🤝 Contributing

Issues and PRs are welcome! See [CONTRIBUTING.md](./CONTRIBUTING.md)

欢迎提交Issue和PR！详见 [CONTRIBUTING.md](./CONTRIBUTING.md)

---

## 📄 License

MIT License - See [LICENSE](./LICENSE)

---

## 💡 Credits

Thanks to the OpenClaw community and this powerful AI assistant platform.

**If this project helps you, please give it a ⭐ Star!**

**如果这个项目帮到了你，请给个 ⭐ Star！**

---

<p align="center">
  <strong>🦞 Protect Your OpenClaw | 守护你的小龙虾 🦞</strong>
</p>
