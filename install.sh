#!/bin/bash
#
# OpenClaw Safety Kit - 一键安装脚本
# Usage: ./install.sh
#

set -e

echo "🛡️  OpenClaw Safety Kit 安装程序"
echo "═══════════════════════════════════════════════════"
echo ""

# 检查OpenClaw安装
if [ ! -d "$HOME/.openclaw" ]; then
    echo "⚠️  未检测到OpenClaw安装"
    echo ""
    echo "请先安装OpenClaw: https://openclaw.ai"
    exit 1
fi

WORKSPACE_DIR="${HOME}/.openclaw/workspace"
SAFETY_DIR="${WORKSPACE_DIR}/scripts/safety"
EMERGENCY_DIR="${WORKSPACE_DIR}/scripts/emergency"
BACKUP_DIR="${HOME}/.openclaw/backups"

echo "📁 安装位置: $WORKSPACE_DIR"
echo ""

# 创建目录
echo "📂 创建目录..."
mkdir -p "$SAFETY_DIR"
mkdir -p "$EMERGENCY_DIR"
mkdir -p "$BACKUP_DIR"
echo "✅ 目录创建完成"
echo ""

# 复制脚本
echo "📋 安装脚本..."

# 安全工具
cp scripts/safety/backup.sh "$SAFETY_DIR/"
cp scripts/safety/pre_check.sh "$SAFETY_DIR/"
cp scripts/safety/safe_execute.sh "$SAFETY_DIR/"

# 急救工具
cp scripts/emergency/rescue.sh "$EMERGENCY_DIR/"
cp scripts/emergency/doctor.sh "$EMERGENCY_DIR/"

# 进度工具
cp scripts/progress.sh "${WORKSPACE_DIR}/scripts/"

# 一键救活
cp SAVE_ME.sh "$WORKSPACE_DIR/"

# 添加执行权限
chmod +x "$SAFETY_DIR"/*.sh
chmod +x "$EMERGENCY_DIR"/*.sh
chmod +x "${WORKSPACE_DIR}/scripts/progress.sh"
chmod +x "$WORKSPACE_DIR/SAVE_ME.sh"

echo "✅ 脚本安装完成"
echo ""

# 创建桌面快捷方式（macOS）
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🖥️  创建桌面快捷方式..."
    
    DESKTOP_APP="$HOME/Desktop/SaveKabot.app"
    
    cat > /tmp/save_kabot.applescript << 'APPLESCRIPT'
tell application "Terminal"
    activate
    set newWindow to do script "
cd ~/.openclaw/workspace
echo '🆘 启动OpenClaw紧急恢复工具...'
echo ''
./SAVE_ME.sh
echo ''
echo '按回车键关闭窗口...'
read"
    set custom title of newWindow to "🆘 OpenClaw Recovery"
    set bounds of front window to {100, 100, 800, 600}
end tell
APPLESCRIPT
    
    osacompile -o "$DESKTOP_APP" /tmp/save_kabot.applescript 2>/dev/null || true
    
    if [ -d "$DESKTOP_APP" ]; then
        echo "✅ 桌面快捷方式已创建: $DESKTOP_APP"
    else
        echo "⚠️  桌面快捷方式创建失败（需要手动创建）"
    fi
    echo ""
fi

# 创建初始备份
echo "💾 创建初始备份..."
if [ -f "$HOME/.openclaw/openclaw.json" ]; then
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    cp "$HOME/.openclaw/openclaw.json" "$BACKUP_DIR/openclaw.json.backup.${TIMESTAMP}"
    echo "✅ 初始备份已创建"
else
    echo "⚠️  未找到配置文件，跳过初始备份"
fi
echo ""

# 安装完成
echo "═══════════════════════════════════════════════════"
echo "✅ 安装完成！"
echo "═══════════════════════════════════════════════════"
echo ""
echo "📚 使用指南:"
echo ""
echo "1. 日常使用（执行高风险操作前）:"
echo "   cd ~/.openclaw/workspace"
echo "   ./scripts/safety/safe_execute.sh model_change 'your command'"
echo ""
echo "2. 系统崩溃时:"
echo "   双击桌面 'SaveKabot' 图标"
echo "   或在终端执行:"
echo "   cd ~/.openclaw/workspace && ./SAVE_ME.sh"
echo ""
echo "3. 系统诊断:"
echo "   ./scripts/emergency/doctor.sh"
echo ""
echo "📖 详细文档:"
echo "   README.md - 项目说明"
echo "   docs/SAFETY.md - 安全操作指南"
echo "   docs/EMERGENCY.md - 紧急恢复指南"
echo ""
echo "═══════════════════════════════════════════════════"
echo ""
