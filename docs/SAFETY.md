# 安全操作指南

OpenClaw Safety Kit 使用指南

## 工具概述

| 工具 | 路径 | 用途 |
|------|------|------|
| `backup.sh` | `scripts/safety/backup.sh` | 自动备份和回滚 |
| `pre_check.sh` | `scripts/safety/pre_check.sh` | 操作前安全检查 |
| `safe_execute.sh` | `scripts/safety/safe_execute.sh` | 整合安全检查+备份+进度+执行 |
| `progress.sh` | `scripts/progress.sh` | 进度条显示函数库 |

---

## 快速使用

### 方式1: 全自动安全模式 (推荐)

```bash
# 安全执行高风险操作
cd ~/.openclaw/workspace
./scripts/safety/safe_execute.sh model_change "你的命令"

# 示例: 安全切换Agent模型
./scripts/safety/safe_execute.sh model_change \
    "openclaw agent --agent kabot-stock -m '测试' --local"
```

这个命令会:
1. 执行安全检查
2. 自动备份配置
3. 显示执行进度
4. 验证执行结果

### 方式2: 分步执行

```bash
cd ~/.openclaw/workspace
source scripts/safety/backup.sh
source scripts/progress.sh

# 1. 备份
progress_init "变更配置"
backup_before_change ~/.openclaw/openclaw.json "模型变更"

# 2. 检查
./scripts/safety/pre_check.sh model_change ~/.openclaw/openclaw.json

# 3. 执行 (带进度)
progress_update 50 "执行中..."
# ... 你的命令 ...
progress_success "完成"
```

### 方式3: 单独使用备份

```bash
source scripts/safety/backup.sh

# 备份文件
backup_before_change ~/.openclaw/openclaw.json "描述"

# 查看备份
list_recent_backups

# 回滚
rollback_to_backup /path/to/backup.file
```

---

## 操作类型

| 类型 | 风险等级 | 说明 |
|------|---------|------|
| `model_change` | ⭐⭐⭐⭐⭐ | 变更Agent模型 |
| `agent_config` | ⭐⭐⭐⭐ | Agent配置变更 |
| `gateway_restart` | ⭐⭐⭐⭐⭐ | Gateway重启 |
| `file_edit` | ⭐⭐⭐ | 编辑文件 |
| `file_delete` | ⭐⭐⭐⭐ | 删除文件 |

---

## 安全原则

1. **先备份再操作** - 所有修改前自动备份
2. **先测试再应用** - 隔离测试后再全局应用
3. **渐进式变更** - 一次只改一个地方
4. **保持fallback** - 主模型Kimi始终可用
5. **实时反馈** - 长时间操作显示进度

---

## 紧急情况

如果系统崩溃，执行：

```bash
# 一键救活
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

或双击桌面 `SaveKabot` 图标。

详细指南: [EMERGENCY.md](./EMERGENCY.md)
