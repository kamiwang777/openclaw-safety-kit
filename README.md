# OpenClaw Safety Kit

一套用于保护OpenClaw系统稳定性的安全工具集。提供预防性备份、操作前检查、进度反馈和一键恢复功能。

[English](./README_EN.md) | 简体中文

---

## 🎯 功能特性

### 🔒 预防机制
- **自动备份** - 任何配置变更前自动备份
- **安全检查** - 操作前7项安全检查
- **进度反馈** - 长时间操作显示实时进度
- **安全执行** - 整合检查+备份+执行+验证

### 🆘 急救机制
- **一键救活** - 系统崩溃时快速恢复
- **交互式救援** - 向导式恢复流程
- **系统诊断** - 10项健康检查
- **紧急模式** - 重置到最小可用配置

---

## 📦 安装

### 方式1: 一键安装（推荐）

```bash
git clone https://github.com/kami/openclaw-safety-kit.git
cd openclaw-safety-kit
./install.sh
```

### 方式2: 手动安装

```bash
# 1. 克隆仓库
git clone https://github.com/kami/openclaw-safety-kit.git

# 2. 复制到你的OpenClaw工作空间
cp -r openclaw-safety-kit/scripts ~/.openclaw/workspace/
cp openclaw-safety-kit/SAVE_ME.sh ~/.openclaw/workspace/

# 3. 添加执行权限
chmod +x ~/.openclaw/workspace/scripts/*/*.sh
chmod +x ~/.openclaw/workspace/SAVE_ME.sh
```

---

## 🚀 快速开始

### 日常使用

```bash
cd ~/.openclaw/workspace

# 执行高风险操作前（例如：切换模型）
./scripts/safety/safe_execute.sh model_change "your command here"
```

### 系统崩溃时

```bash
# 双击桌面的 SaveKabot 图标
# 或在终端执行：
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

---

## 📚 使用指南

### 安全操作模式

```bash
# 全自动安全模式
./scripts/safety/safe_execute.sh <operation_type> "<command>"

# 支持的 operation_type:
# - model_change    (变更模型)
# - agent_config    (Agent配置)
# - gateway_restart (重启Gateway)
# - file_edit       (编辑文件)
# - file_delete     (删除文件)
```

### 单独使用工具

```bash
# 备份配置
source scripts/safety/backup.sh
backup_before_change ~/.openclaw/openclaw.json "描述"

# 安全检查
./scripts/safety/pre_check.sh model_change ~/.openclaw/openclaw.json

# 系统诊断
./scripts/emergency/doctor.sh
```

---

## 🆘 急救指南

当OpenClaw崩溃时：

1. **打开系统终端**（不是OpenClaw UI）
2. 执行：
   ```bash
   cd ~/.openclaw/workspace
   ./SAVE_ME.sh
   ```
3. 按提示选择恢复方式：
   - `[1]` 自动恢复 - 自动找到最新备份
   - `[2]` 手动选择 - 从列表中选特定备份
   - `[3]` 紧急模式 - 重置到最小配置

详细指南：[EMERGENCY.md](./docs/EMERGENCY.md)

---

## 📁 项目结构

```
openclaw-safety-kit/
├── README.md                    # 本文件
├── install.sh                   # 安装脚本
├── SAVE_ME.sh                   # 一键救活入口
├── scripts/
│   ├── safety/                 # 预防工具
│   │   ├── backup.sh           # 自动备份
│   │   ├── pre_check.sh        # 安全检查
│   │   └── safe_execute.sh     # 安全执行器
│   ├── emergency/              # 急救工具
│   │   ├── rescue.sh           # 交互式救援
│   │   └── doctor.sh           # 系统诊断
│   └── progress.sh             # 进度显示
└── docs/
    ├── SAFETY.md               # 安全操作指南
    └── EMERGENCY.md            # 紧急恢复指南
```

---

## ⚠️ 风险等级

| 操作类型 | 风险等级 | 保护措施 |
|---------|---------|---------|
| 修改Gateway配置 | ⭐⭐⭐⭐⭐ | ✅ 备份 + ✅ 检查 + ✅ 进度 |
| 变更Agent模型 | ⭐⭐⭐⭐⭐ | ✅ 备份 + ✅ 检查 + ✅ 进度 |
| 修改核心配置 | ⭐⭐⭐⭐⭐ | ✅ 备份 + ✅ 检查 + ✅ 进度 |
| 更新OpenClaw | ⭐⭐⭐⭐⭐ | ✅ 备份 + ✅ 检查 + ✅ 进度 |
| 修改系统文件 | ⭐⭐⭐⭐ | ✅ 备份 + ✅ 检查 + ✅ 进度 |
| 删除/移动文件 | ⭐⭐⭐⭐ | ✅ 备份 + ✅ 进度 |
| 重启服务 | ⭐⭐⭐ | ✅ 备份 + ✅ 进度 |

---

## 🤝 贡献

欢迎提交Issue和PR！详见 [CONTRIBUTING.md](./CONTRIBUTING.md)

---

## 📄 许可证

MIT License - 详见 [LICENSE](./LICENSE) 文件

---

## 💡 致谢

感谢OpenClaw社区和这个强大的AI助手平台。

**如果这个项目帮到了你，请给个 ⭐ Star！**
