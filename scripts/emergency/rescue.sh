#!/bin/bash
#
# 一键救活脚本 - 系统崩溃时自动恢复
# 用法: ./emergency/rescue.sh
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="${HOME}/.openclaw/workspace"
CONFIG_FILE="${HOME}/.openclaw/openclaw.json"
BACKUP_DIR="${HOME}/.openclaw/backups"

echo "🚨 OpenClaw 紧急恢复工具"
echo "═══════════════════════════════════════════════════"
echo ""
echo "当前时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# 颜色定义 (不使用避免显示问题)
PASS() { echo "✓ $1"; }
FAIL() { echo "✗ $1"; }
WARN() { echo "⚠ $1"; }
INFO() { echo "  $1"; }

# 步骤计数
STEP=0
next_step() {
    STEP=$((STEP + 1))
    echo ""
    echo "📍 步骤 $STEP: $1"
    echo "───────────────────────────────────────────────────"
}

# 步骤1: 诊断当前状态
next_step "诊断系统状态"

INFO "检查Gateway状态..."
if command -v openclaw &> /dev/null; then
    if openclaw gateway status 2>&1 | grep -q "running\|active"; then
        PASS "Gateway正在运行"
    else
        WARN "Gateway未运行或状态异常"
    fi
else
    FAIL "openclaw命令未找到"
fi

INFO "检查配置文件..."
if [ -f "$CONFIG_FILE" ]; then
    PASS "配置文件存在"
    INFO "配置大小: $(ls -lh "$CONFIG_FILE" 2>/dev/null | awk '{print $5}')"
    INFO "最后修改: $(stat -f %Sm "$CONFIG_FILE" 2>/dev/null || stat -c %y "$CONFIG_FILE" 2>/dev/null)"
else
    FAIL "配置文件丢失!"
fi

INFO "检查备份文件..."
if [ -d "$BACKUP_DIR" ]; then
    BACKUP_COUNT=$(ls -1 "$BACKUP_DIR"/*.backup.* 2>/dev/null | wc -l)
    if [ $BACKUP_COUNT -gt 0 ]; then
        PASS "找到 $BACKUP_COUNT 个备份文件"
        INFO "最新备份:"
        ls -lt "$BACKUP_DIR"/*.backup.* 2>/dev/null | head -3 | while read line; do
            INFO "  $line"
        done
    else
        WARN "备份目录存在但没有备份文件"
    fi
else
    FAIL "备份目录不存在"
fi

# 步骤2: 选择恢复方式
next_step "选择恢复方式"

echo ""
echo "请选择恢复方式:"
echo ""
echo "  [1] 自动恢复 (推荐)"
echo "      - 自动找到最后一个稳定备份"
echo "      - 恢复配置并重启Gateway"
echo ""
echo "  [2] 手动选择备份"
echo "      - 从列表中选择特定备份"
echo ""
echo "  [3] 紧急模式"
echo "      - 重置到最小配置"
echo "      - 只保留kabot-core + Kimi"
echo ""
echo "  [4] 仅诊断"
echo "      - 只检查不恢复"
echo ""
echo "  [q] 退出"
echo ""

read -p "请选择 [1-4/q]: " choice
echo ""

case "$choice" in
    1)
        # 自动恢复
        echo "🔄 执行自动恢复..."
        
        # 找到最新的备份
        LATEST_BACKUP=$(ls -t "$BACKUP_DIR"/*.backup.* 2>/dev/null | grep -v ".meta$" | head -1)
        
        if [ -z "$LATEST_BACKUP" ]; then
            FAIL "没有找到备份文件!"
            echo ""
            echo "💡 建议: 选择选项3进入紧急模式"
            exit 1
        fi
        
        echo "找到最新备份: $LATEST_BACKUP"
        
        # 先备份当前状态（即使可能损坏）
        if [ -f "$CONFIG_FILE" ]; then
            CORRUPT_BACKUP="${BACKUP_DIR}/corrupt.backup.$(date +%Y%m%d_%H%M%S)"
            cp "$CONFIG_FILE" "$CORRUPT_BACKUP"
            INFO "当前配置已保存到: $CORRUPT_BACKUP"
        fi
        
        # 执行恢复
        echo ""
        echo "正在恢复..."
        cp "$LATEST_BACKUP" "$CONFIG_FILE"
        PASS "配置已恢复"
        
        # 验证配置
        if command -v jq &> /dev/null; then
            if jq empty "$CONFIG_FILE" 2>/dev/null; then
                PASS "配置JSON格式正确"
            else
                FAIL "恢复的配置格式错误!"
                exit 1
            fi
        fi
        
        # 重启Gateway
        echo ""
        echo "重启Gateway..."
        if command -v openclaw &> /dev/null; then
            openclaw gateway restart 2>&1 || true
            sleep 3
            
            if openclaw gateway status 2>&1 | grep -q "running\|active"; then
                echo ""
                PASS "✅ 恢复成功! Gateway已重启"
            else
                echo ""
                FAIL "Gateway重启失败，请手动检查"
            fi
        fi
        ;;
        
    2)
        # 手动选择
        echo "📋 可用备份列表:"
        echo ""
        
        BACKUPS=($(ls -t "$BACKUP_DIR"/*.backup.* 2>/dev/null | grep -v ".meta$"))
        
        if [ ${#BACKUPS[@]} -eq 0 ]; then
            FAIL "没有可用的备份文件"
            exit 1
        fi
        
        i=1
        for backup in "${BACKUPS[@]}"; do
            BASENAME=$(basename "$backup")
            SIZE=$(ls -lh "$backup" 2>/dev/null | awk '{print $5}')
            TIME=$(stat -f %Sm "$backup" 2>/dev/null || stat -c %y "$backup" 2>/dev/null)
            echo "  [$i] $BASENAME ($SIZE, $TIME)"
            ((i++))
        done
        
        echo ""
        read -p "选择备份编号 [1-$((i-1))]: " backup_num
        
        if [[ "$backup_num" =~ ^[0-9]+$ ]] && [ "$backup_num" -ge 1 ] && [ "$backup_num" -lt "$i" ]; then
            SELECTED_BACKUP="${BACKUPS[$((backup_num-1))]}"
            echo ""
            echo "恢复: $SELECTED_BACKUP"
            cp "$SELECTED_BACKUP" "$CONFIG_FILE"
            PASS "配置已恢复"
            
            echo ""
            echo "重启Gateway..."
            openclaw gateway restart 2>&1 || true
        else
            FAIL "无效的选择"
            exit 1
        fi
        ;;
        
    3)
        # 紧急模式 - 最小配置
        echo "🆘 进入紧急模式..."
        echo ""
        
        # 备份当前配置
        if [ -f "$CONFIG_FILE" ]; then
            cp "$CONFIG_FILE" "${BACKUP_DIR}/emergency_backup_$(date +%Y%m%d_%H%M%S)"
        fi
        
        # 生成最小配置
        cat > "$CONFIG_FILE" << 'EOF'
{
  "meta": {
    "lastTouchedVersion": "2026.2.15",
    "lastTouchedAt": "2026-03-06T00:00:00.000Z"
  },
  "auth": {
    "profiles": {
      "moonshot:default": {
        "provider": "moonshot",
        "mode": "api_key"
      }
    }
  },
  "models": {
    "mode": "merge",
    "providers": {
      "moonshot": {
        "baseUrl": "https://api.moonshot.cn/v1",
        "apiKey": "__OPENCLAW_REDACTED__",
        "api": "openai-completions",
        "models": [
          {
            "id": "kimi-k2.5",
            "name": "Kimi K2.5",
            "reasoning": false,
            "input": ["text"],
            "cost": {"input": 0, "output": 0, "cacheRead": 0, "cacheWrite": 0},
            "contextWindow": 256000,
            "maxTokens": 8192
          }
        ]
      }
    }
  },
  "agents": {
    "defaults": {
      "model": {"primary": "moonshot/kimi-k2.5"},
      "models": {"moonshot/kimi-k2.5": {"alias": "Kimi"}},
      "workspace": "/Users/USER/.openclaw/workspace",
      "compaction": {"mode": "safeguard"},
      "maxConcurrent": 4,
      "subagents": {"maxConcurrent": 8}
    },
    "list": [
      {
        "id": "kabot-core",
        "default": true,
        "name": "kabot-core",
        "identity": {
          "name": "KABOT Core",
          "emoji": "👾",
          "avatar": "./avatar.svg"
        },
        "model": {"primary": "moonshot/kimi-k2.5"}
      }
    ]
  },
  "channels": {},
  "gateway": {
    "port": 18789,
    "mode": "local",
    "bind": "loopback",
    "auth": {"mode": "token", "token": "__OPENCLAW_REDACTED__"}
  },
  "memory": {
    "backend": "qmd",
    "qmd": {
      "command": "qmd",
      "includeDefaultMemory": true,
      "paths": [{"path": "~/.openclaw/workspace", "name": "memory-root"}],
      "sessions": {"enabled": false},
      "update": {"interval": "5m", "debounceMs": 15000}
    }
  }
}
EOF
        
        echo "✅ 已生成最小配置"
        echo "  - 只保留kabot-core"
        echo "  - 使用Kimi模型"
        echo ""
        echo "重启Gateway..."
        openclaw gateway restart 2>&1 || true
        
        echo ""
        echo "✅ 紧急恢复完成!"
        echo ""
        echo "💡 其他Agent需要重新配置:"
        echo "  1. 检查基本功能正常"
        echo "  2. 逐步添加其他Agent"
        echo "  3. 从备份恢复完整配置"
        ;;
        
    4)
        # 仅诊断
        echo "🔍 诊断完成，未执行恢复"
        echo ""
        echo "手动恢复命令:"
        echo "  查看备份: ls -lt ${BACKUP_DIR}/"
        echo "  恢复配置: cp ${BACKUP_DIR}/xxx.backup.xxx ${CONFIG_FILE}"
        echo "  重启服务: openclaw gateway restart"
        ;;
        
    q|Q)
        echo "已退出"
        exit 0
        ;;
        
    *)
        FAIL "无效选择"
        exit 1
        ;;
esac

echo ""
echo "═══════════════════════════════════════════════════"
echo ""
echo "恢复完成后的建议操作:"
echo "  1. 测试基本对话功能"
echo "  2. 执行: openclaw doctor"
echo "  3. 检查所有Agent状态"
echo ""
echo "如果仍有问题，查看日志:"
echo "  openclaw logs"
echo ""
echo "═══════════════════════════════════════════════════"
