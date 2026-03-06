# 🆘 紧急恢复指南

当OpenClaw系统崩溃或无法响应时，使用本指南快速恢复。

---

## 最快恢复方式

### 双击桌面图标（推荐）

安装后，桌面上会有 `SaveKabot` 图标。

**当系统崩溃时：**
1. 双击 `SaveKabot` 图标
2. 终端自动打开并执行恢复
3. 按提示选择恢复方式
4. 等待恢复完成

---

## 命令行恢复

### 方式1: 一键救活

```bash
cd ~/.openclaw/workspace
./SAVE_ME.sh
```

### 方式2: 详细诊断

```bash
cd ~/.openclaw/workspace
./scripts/emergency/doctor.sh
```

---

## 恢复选项说明

### [1] 自动恢复（推荐）

- 自动找到最新的配置备份
- 恢复配置文件
- 重启Gateway
- 适合：有备份且知道最后配置正常

### [2] 手动选择

- 列出所有可用的备份
- 选择特定时间点的备份
- 恢复并重启
- 适合：需要回滚到特定版本

### [3] 紧急模式

- 生成最小配置
- 只保留 kabot-core + Kimi
- 其他Agent需要重新配置
- 适合：完全无法启动，或配置严重损坏

---

## 手动恢复步骤

如果自动恢复失败：

### 步骤1: 查看备份

```bash
ls -lt ~/.openclaw/backups/
```

### 步骤2: 恢复配置

```bash
# 替换 xxx 为备份文件名
cp ~/.openclaw/backups/openclaw.json.backup.xxx \
   ~/.openclaw/openclaw.json
```

### 步骤3: 重启Gateway

```bash
openclaw gateway restart
```

### 步骤4: 验证

```bash
openclaw doctor
```

---

## 常见问题

### Q: 找不到备份怎么办？

**A**: 使用紧急模式：
```bash
./SAVE_ME.sh
# 选择选项3: 紧急模式
```

这会用最小配置启动，然后你可以逐步恢复其他配置。

### Q: Gateway无法重启？

**A**:
```bash
# 强制结束所有OpenClaw进程
pkill -f openclaw

# 重新启动
openclaw gateway start
```

### Q: 恢复后Agent不工作？

**A**:
```bash
# 检查Agent状态
openclaw agents list

# 重启特定Agent
openclaw agent --agent kabot-stock -m "init"
```

### Q: 模型切换后无响应？

**A**:
1. 检查API Key是否有效
2. 检查网络连接
3. 回滚到之前的模型配置
4. 使用 `--local` 模式测试

---

## 预防措施

- **定期备份**：使用 `./scripts/safety/backup.sh`
- **变更前检查**：使用 `./scripts/safety/pre_check.sh`
- **安全模式**：使用 `./scripts/safety/safe_execute.sh`

---

## 获取帮助

- 查看日志：`openclaw logs`
- 系统诊断：`./scripts/emergency/doctor.sh`
- 提交Issue：[GitHub Issues](https://github.com/kami/openclaw-safety-kit/issues)
