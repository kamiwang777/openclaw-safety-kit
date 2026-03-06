#!/bin/bash
#
# 操作前安全检查清单
# 用法: ./safety/pre_check.sh [操作类型] [目标文件]
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/backup.sh" 2>/dev/null || true

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

OPERATION_TYPE="${1:-unknown}"
TARGET_FILE="${2:-}"

echo "═══════════════════════════════════════════════════"
echo "           操作前安全检查清单"
echo "═══════════════════════════════════════════════════"
echo ""
echo "操作类型: $OPERATION_TYPE"
echo "目标文件: ${TARGET_FILE:-无}"
echo ""

PASS=0
FAIL=0
WARN=0

check_pass() {
    echo -e "${GREEN}✓${NC} $1"
    ((PASS++))
}

check_fail() {
    echo -e "${RED}✗${NC} $1"
    ((FAIL++))
}

check_warn() {
    echo -e "${YELLOW}⚠${NC} $1"
    ((WARN++))
}

echo "📋 检查清单:"
echo ""

# 检查1: 文件是否存在
if [ -n "$TARGET_FILE" ]; then
    if [ -f "$TARGET_FILE" ]; then
        check_pass "目标文件存在"
    else
        check_fail "目标文件不存在: $TARGET_FILE"
    fi
else
    check_warn "未指定目标文件"
fi

# 检查2: 是否有写权限
if [ -n "$TARGET_FILE" ] && [ -f "$TARGET_FILE" ]; then
    if [ -w "$TARGET_FILE" ]; then
        check_pass "有写权限"
    else
        check_fail "无写权限: $TARGET_FILE"
    fi
fi

# 检查3: JSON格式 (如果是JSON文件)
if [ -n "$TARGET_FILE" ] && [[ "$TARGET_FILE" == *.json ]]; then
    if command -v jq &> /dev/null; then
        if jq empty "$TARGET_FILE" 2>/dev/null; then
            check_pass "JSON格式正确"
        else
            check_fail "JSON格式错误"
        fi
    else
        check_warn "未安装jq，跳过JSON验证"
    fi
fi

# 检查4: 备份机制
if [ -d "$BACKUP_DIR" ]; then
    check_pass "备份目录存在"
else
    check_warn "备份目录不存在，将自动创建"
    mkdir -p "$BACKUP_DIR"
fi

# 检查5: 磁盘空间
AVAILABLE=$(df -h "$HOME" | tail -1 | awk '{print $4}')
if [ -n "$AVAILABLE" ]; then
    check_pass "磁盘空间充足: $AVAILABLE 可用"
else
    check_warn "无法检查磁盘空间"
fi

# 检查6: 根据操作类型的特殊检查
case "$OPERATION_TYPE" in
    "model_change"|"agent_config")
        # 检查API Key
        if [ -n "$OPENROUTER_API_KEY" ] || [ -n "$MOONSHOT_API_KEY" ]; then
            check_pass "API Key已设置"
        else
            check_warn "未检测到API Key环境变量"
        fi
        
        # 测试OpenRouter连通性
        if [ -n "$OPENROUTER_API_KEY" ]; then
            HTTP_CODE=$(curl -s -o /dev/null -w '%{http_code}' \
                https://openrouter.ai/api/v1/models \
                -H "Authorization: Bearer $OPENROUTER_API_KEY" \
                --max-time 5 2>/dev/null || echo "000")
            if [ "$HTTP_CODE" = "200" ]; then
                check_pass "OpenRouter API连通"
            else
                check_warn "OpenRouter API测试失败 (HTTP $HTTP_CODE)"
            fi
        fi
        ;;
    "gateway_restart"|"service_restart")
        check_warn "⚠️ 高风险操作: 服务重启"
        echo ""
        echo -e "${YELLOW}确保:"
        echo "  1. 已备份所有配置"
        echo "  2. 知道如何手动恢复"
        echo "  3. 非紧急时段执行"
        echo -e "${NC}"
        ;;
    "file_delete"|"file_move")
        check_warn "⚠️ 破坏性操作: 删除/移动文件"
        ;;
esac

echo ""
echo "═══════════════════════════════════════════════════"
echo "检查结果: ${GREEN}$PASS 通过${NC}, ${YELLOW}$WARN 警告${NC}, ${RED}$FAIL 失败${NC}"
echo "═══════════════════════════════════════════════════"
echo ""

if [ $FAIL -gt 0 ]; then
    echo -e "${RED}❌ 检查未通过，建议不要继续操作${NC}"
    echo ""
    exit 1
elif [ $WARN -gt 0 ]; then
    echo -e "${YELLOW}⚠️ 有警告，请确认后再继续${NC}"
    echo ""
    read -p "是否继续? (y/N): " confirm
    if [[ ! $confirm =~ ^[Yy]$ ]]; then
        echo "已取消操作"
        exit 0
    fi
else
    echo -e "${GREEN}✓ 所有检查通过${NC}"
    echo ""
fi

# 执行备份
if [ -n "$TARGET_FILE" ] && [ -f "$TARGET_FILE" ]; then
    echo "🔄 正在备份..."
    backup_before_change "$TARGET_FILE" "$OPERATION_TYPE"
    echo ""
fi

echo -e "${GREEN}✅ 安全检查完成，可以继续操作${NC}"
echo ""
exit 0
