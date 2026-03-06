#!/bin/bash
#
# 一键救活 - 最简化的恢复方式
# 用法: 直接运行 ./SAVE_ME.sh
#

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RESCUE_SCRIPT="${SCRIPT_DIR}/scripts/emergency/rescue.sh"

echo ""
echo "🆘 启动紧急恢复..."
echo ""

if [ -f "$RESCUE_SCRIPT" ]; then
    bash "$RESCUE_SCRIPT"
else
    echo "❌ 找不到救援脚本: $RESCUE_SCRIPT"
    echo ""
    echo "手动恢复步骤:"
    echo "1. 找到备份: ls -lt ~/.openclaw/backups/"
    echo "2. 恢复配置: cp ~/.openclaw/backups/xxx ~/.openclaw/openclaw.json"
    echo "3. 重启: openclaw gateway restart"
fi
