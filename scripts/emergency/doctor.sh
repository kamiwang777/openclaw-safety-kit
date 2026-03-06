#!/bin/bash
#
# 快速诊断脚本 - 检查系统健康状态
# 用法: ./emergency/doctor.sh
#

set -e

CONFIG_FILE="${HOME}/.openclaw/openclaw.json"
BACKUP_DIR="${HOME}/.openclaw/backups"

echo "🔍 OpenClaw 快速诊断"
echo "═══════════════════════════════════════════════════"
echo ""
echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# 计数器
CHECKS=0
PASSES=0
WARNS=0
FAILS=0

check() {
    CHECKS=$((CHECKS + 1))
    echo -n "  [$CHECKS] $1 ... "
}

pass() {
    echo "✓ $1"
    PASSES=$((PASSES + 1))
}

warn() {
    echo "⚠ $1"
    WARNS=$((WARNS + 1))
}

fail() {
    echo "✗ $1"
    FAILS=$((FAILS + 1))
}

# 1. 检查openclaw命令
check "openclaw命令"
if command -v openclaw &> /dev/null; then
    pass "已安装"
else
    fail "未找到"
fi

# 2. 检查Gateway状态
check "Gateway状态"
if openclaw gateway status 2>&1 | grep -q "running\|active"; then
    pass "运行中"
else
    fail "未运行"
fi

# 3. 检查配置文件
check "配置文件"
if [ -f "$CONFIG_FILE" ]; then
    SIZE=$(ls -lh "$CONFIG_FILE" 2>/dev/null | awk '{print $5}')
    pass "存在 ($SIZE)"
else
    fail "不存在"
fi

# 4. 检查JSON格式
check "配置JSON格式"
if command -v jq &> /dev/null; then
    if jq empty "$CONFIG_FILE" 2>/dev/null; then
        pass "有效"
    else
        fail "JSON语法错误"
    fi
else
    warn "未安装jq，跳过"
fi

# 5. 检查备份
check "备份文件"
if [ -d "$BACKUP_DIR" ]; then
    COUNT=$(ls -1 "$BACKUP_DIR"/*.backup.* 2>/dev/null | wc -l)
    if [ $COUNT -gt 0 ]; then
        pass "$COUNT 个备份"
    else
        warn "备份目录为空"
    fi
else
    fail "备份目录不存在"
fi

# 6. 检查API Key
check "Moonshot API Key"
if [ -n "$MOONSHOT_API_KEY" ] || grep -q "__OPENCLAW_REDACTED__" "$CONFIG_FILE" 2>/dev/null; then
    pass "已配置"
else
    warn "可能未配置"
fi

# 7. 检查工作空间
check "工作空间"
if [ -d "${HOME}/.openclaw/workspace" ]; then
    pass "存在"
else
    fail "不存在"
fi

# 8. 检查Skills
check "Skills目录"
if [ -d "${HOME}/.openclaw/workspace/skills" ]; then
    SKILL_COUNT=$(ls -1 "${HOME}/.openclaw/workspace/skills" 2>/dev/null | wc -l)
    pass "$SKILL_COUNT 个skills"
else
    warn "不存在"
fi

# 9. 检查磁盘空间
check "磁盘空间"
USAGE=$(df -h "$HOME" 2>/dev/null | tail -1 | awk '{print $5}' | tr -d '%')
if [ -n "$USAGE" ] && [ "$USAGE" -lt 90 ]; then
    pass "${USAGE}% 使用"
else
    warn "空间不足 (${USAGE}%)"
fi

# 10. 测试基本功能
check "Agent响应"
# 简化的响应测试
if openclaw agent --local -m "test" --json 2>&1 | grep -q "status\|ok"; then
    pass "正常"
else
    warn "可能异常"
fi

echo ""
echo "═══════════════════════════════════════════════════"
echo ""
echo "诊断结果:"
echo "  ✓ 通过: $PASSES"
echo "  ⚠ 警告: $WARNS"
echo "  ✗ 失败: $FAILS"
echo ""

if [ $FAILS -gt 0 ]; then
    echo "❌ 发现严重问题，建议运行:"
    echo "  ./scripts/emergency/rescue.sh"
elif [ $WARNS -gt 0 ]; then
    echo "⚠️  有警告，但系统可用"
    echo "    建议: ./scripts/emergency/doctor.sh --fix"
else
    echo "✅ 系统健康"
fi

echo ""
