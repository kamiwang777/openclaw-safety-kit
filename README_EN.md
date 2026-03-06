# OpenClaw Safety Kit

A comprehensive safety toolkit for protecting OpenClaw system stability. Provides preventive backups, pre-operation checks, progress feedback, and one-click recovery.

简体中文 | [English](./README_EN.md)

---

## 🎯 Features

### 🔒 Prevention
- **Auto Backup** - Automatic backup before any config changes
- **Safety Check** - 7 pre-operation safety checks
- **Progress Feedback** - Real-time progress for long operations
- **Safe Execution** - Integrated check + backup + execute + verify

### 🆘 Emergency
- **One-Click Recovery** - Fast recovery when system crashes
- **Interactive Rescue** - Wizard-style recovery process
- **System Diagnosis** - 10 health checks
- **Emergency Mode** - Reset to minimal working config

---

## 📦 Installation

### Option 1: One-Line Install (Recommended)

```bash
git clone https://github.com/kami/openclaw-safety-kit.git
cd openclaw-safety-kit
./install.sh
```

### Option 2: Manual Install

```bash
# 1. Clone repo
git clone https://github.com/kami/openclaw-safety-kit.git

# 2. Copy to your OpenClaw workspace
cp -r openclaw-safety-kit/scripts ~/.openclaw/workspace/
cp openclaw-safety-kit/SAVE_ME.sh ~/.openclaw/workspace/

# 3. Make executable
chmod +x ~/.openclaw/workspace/scripts/*/*.sh
chmod +x ~/.openclaw/workspace/SAVE_ME.sh
```

---

## 🚀 Quick Start

### Daily Usage

```bash
cd ~/.openclaw/workspace

# Before high-risk operations (e.g., model change)
./scripts/safety/safe_execute.sh model_change "your command here"
```

### System Crash

```bash
# Double-click SaveKabot icon on desktop
# Or in terminal:
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

---

## 📚 Usage Guide

### Safe Operation Mode

```bash
# Full-auto safe mode
./scripts/safety/safe_execute.sh <operation_type> "<command>"

# Supported operation_type:
# - model_change    (change model)
# - agent_config    (agent configuration)
# - gateway_restart (restart gateway)
# - file_edit       (edit file)
# - file_delete     (delete file)
```

### Individual Tools

```bash
# Backup config
source scripts/safety/backup.sh
backup_before_change ~/.openclaw/openclaw.json "description"

# Safety check
./scripts/safety/pre_check.sh model_change ~/.openclaw/openclaw.json

# System diagnosis
./scripts/emergency/doctor.sh
```

---

## 🆘 Emergency Guide

When OpenClaw crashes:

1. **Open system terminal** (not OpenClaw UI)
2. Run:
   ```bash
   cd ~/.openclaw/workspace
   ./SAVE_ME.sh
   ```
3. Select recovery method:
   - `[1]` Auto Recovery - Find latest backup automatically
   - `[2]` Manual Select - Choose specific backup from list
   - `[3]` Emergency Mode - Reset to minimal config

See [EMERGENCY.md](./docs/EMERGENCY.md) for details

---

## 📁 Project Structure

```
openclaw-safety-kit/
├── README.md                    # This file
├── install.sh                   # Install script
├── SAVE_ME.sh                   # One-click recovery entry
├── scripts/
│   ├── safety/                 # Prevention tools
│   │   ├── backup.sh           # Auto backup
│   │   ├── pre_check.sh        # Safety checks
│   │   └── safe_execute.sh     # Safe executor
│   ├── emergency/              # Emergency tools
│   │   ├── rescue.sh           # Interactive rescue
│   │   └── doctor.sh           # System diagnosis
│   └── progress.sh             # Progress display
└── docs/
    ├── SAFETY.md               # Safety operation guide
    └── EMERGENCY.md            # Emergency recovery guide
```

---

## ⚠️ Risk Levels

| Operation Type | Risk Level | Protection |
|---------------|-----------|-----------|
| Modify Gateway Config | ⭐⭐⭐⭐⭐ | ✅ Backup + ✅ Check + ✅ Progress |
| Change Agent Model | ⭐⭐⭐⭐⭐ | ✅ Backup + ✅ Check + ✅ Progress |
| Modify Core Config | ⭐⭐⭐⭐⭐ | ✅ Backup + ✅ Check + ✅ Progress |
| Update OpenClaw | ⭐⭐⭐⭐⭐ | ✅ Backup + ✅ Check + ✅ Progress |
| Modify System Files | ⭐⭐⭐⭐ | ✅ Backup + ✅ Check + ✅ Progress |
| Delete/Move Files | ⭐⭐⭐⭐ | ✅ Backup + ✅ Progress |
| Restart Service | ⭐⭐⭐ | ✅ Backup + ✅ Progress |

---

## 🤝 Contributing

Issues and PRs welcome! See [CONTRIBUTING.md](./CONTRIBUTING.md)

---

## 📄 License

MIT License - see [LICENSE](./LICENSE)

---

## 💡 Credits

Thanks to the OpenClaw community and this powerful AI assistant platform.

**If this project helps you, please give it a ⭐ Star!**
