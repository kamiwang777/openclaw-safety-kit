#!/bin/bash
#
# 安全操作包装器 - 整合安全检查、备份、进度反馈
# 用法: ./safety/safe_execute.sh <操作类型> <命令>
#
# 示例:
#   ./safety/safe_execute.sh model_change "openclaw agent --agent kabot-stock ..."
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../progress.sh" 2>/dev/null || true

OPERATION_TYPE="$1"
shift
COMMAND="$@"

if [ -z "$OPERATION_TYPE" ] || [ -z "$COMMAND" ]; then
    echo "用法: $0 <操作类型> <命令>"
    echo ""
    echo "操作类型:"
    echo "  model_change    - 模型变更"
    echo "  agent_config    - Agent配置变更"
    echo "  gateway_restart - Gateway重启"
    echo "  file_edit       - 文件编辑"
    echo "  file_delete     - 文件删除"
    echo ""
    exit 1
fi

echo "🔒 安全操作模式"
echo "操作类型: $OPERATION_TYPE"
echo "执行命令: $COMMAND"
echo ""

# 第1步：安全检查
echo "📋 步骤1/4: 安全检查"
echo "═══════════════════════"
"${SCRIPT_DIR}/pre_check.sh" "$OPERATION_TYPE"
if [ $? -ne 0 ]; then
    echo "❌ 安全检查未通过，操作已取消"
    exit 1
fi
echo ""

# 第2步：用户确认
echo "⚠️  步骤2/4: 操作确认"
echo "═══════════════════════"
echo ""
echo "即将执行:"
echo "  $COMMAND"
echo ""
echo "变更影响:"
case "$OPERATION_TYPE" in
    "model_change")
        echo "  - 可能影响Agent响应质量"
        echo "  - 可能需要重启Agent生效"
        ;;
    "gateway_restart")
        echo "  - 所有Agent将暂时不可用"
        echo "  - 正在进行的对话可能中断"
        ;;
    "file_edit")
        echo "  - 文件内容将被修改"
        ;;
esac
echo ""
read -p "确认执行? 输入 'yes' 继续: " confirm
echo ""

if [ "$confirm" != "yes" ]; then
    echo "❌ 操作已取消"
    exit 0
fi

# 第3步：执行操作（带进度）
echo "🚀 步骤3/4: 执行操作"
echo "═══════════════════════"
echo ""

START_TIME=$(date +%s)

# 执行命令并捕获输出
OUTPUT_FILE=$(mktemp)

if command -v progress_init &> /dev/null; then
    progress_init "执行: $OPERATION_TYPE"
    
    # 后台执行
    eval "$COMMAND" > "$OUTPUT_FILE" 2>&1 &
    PID=$!
    
    # 模拟进度 (因为实际进度难以获取)
    PROGRESS=0
    while kill -0 $PID 2>/dev/null; do
        sleep 1
        PROGRESS=$((PROGRESS + 5))
        if [ $PROGRESS -gt 95 ]; then
            PROGRESS=95
        fi
        ELAPSED=$(($(date +%s) - START_TIME))
        progress_update $PROGRESS "执行中... ${ELAPSED}s"
    done
    
    wait $PID
    EXIT_CODE=$?
    progress_update 100 "完成"
else
    # 简单执行
    echo "▶ 执行中..."
    eval "$COMMAND" > "$OUTPUT_FILE" 2>&1
    EXIT_CODE=$?
fi

END_TIME=$(date +%s)
DURATION=$((END_TIME - START_TIME))

echo ""

# 显示输出
echo "📄 执行输出:"
echo "═══════════════════════"
cat "$OUTPUT_FILE"
rm "$OUTPUT_FILE"
echo ""

# 第4步：验证结果
echo "✅ 步骤4/4: 结果验证"
echo "═══════════════════════"
echo ""

if [ $EXIT_CODE -eq 0 ]; then
    echo -e "✓ 命令执行成功 (耗时: ${DURATION}s)"
    
    # 根据操作类型进行验证
    case "$OPERATION_TYPE" in
        "model_change"|"agent_config")
            echo ""
            echo "建议验证:"
            echo "  1. 测试Agent响应是否正常"
            echo "  2. 检查模型是否正确切换"
            echo ""
            echo "验证命令:"
            echo "  openclaw agent --agent <agent_name> -m '测试消息' --local"
            ;;
        "gateway_restart")
            echo ""
            echo "验证命令:"
            echo "  openclaw gateway status"
            ;;
    esac
else
    echo -e "✗ 命令执行失败 (退出码: $EXIT_CODE)"
    echo ""
    echo "如需回滚，请查看之前的备份文件"
    echo "备份目录: ${HOME}/.openclaw/backups/"
fi

echo ""
echo "═══════════════════════════════════════════════════"
echo ""

exit $EXIT_CODE
