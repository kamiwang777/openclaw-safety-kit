#!/bin/bash
#
# 配置自动备份脚本
# 用法: source safety/backup.sh && backup_before_change "配置文件路径"
#

BACKUP_DIR="${HOME}/.openclaw/backups"
mkdir -p "$BACKUP_DIR"

# 自动备份函数
backup_before_change() {
    local target_file="$1"
    local change_desc="${2:-配置变更}"
    
    if [ ! -f "$target_file" ]; then
        echo "⚠️ 文件不存在: $target_file"
        return 1
    fi
    
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local filename=$(basename "$target_file")
    local backup_file="${BACKUP_DIR}/${filename}.backup.${timestamp}"
    local metadata_file="${backup_file}.meta"
    
    # 执行备份
    cp "$target_file" "$backup_file"
    
    # 记录元数据
    cat > "$metadata_file" << EOF
备份时间: $(date "+%Y-%m-%d %H:%M:%S")
原文件: $target_file
变更描述: $change_desc
文件大小: $(ls -lh "$target_file" | awk '{print $5}')
文件哈希: $(md5 -q "$target_file")
EOF
    
    echo "✅ 已备份: $backup_file"
    echo "📋 元数据: $metadata_file"
    
    # 导出回滚命令到临时文件
    local rollback_cmd="cp \"$backup_file\" \"$target_file\""
    echo "$rollback_cmd" > "/tmp/rollback_${timestamp}.sh"
    chmod +x "/tmp/rollback_${timestamp}.sh"
    
    echo "🔄 回滚命令: /tmp/rollback_${timestamp}.sh"
    echo ""
    
    return 0
}

# 显示最近的备份
list_recent_backups() {
    local limit="${1:-5}"
    echo "📦 最近的 $limit 个备份:"
    echo ""
    ls -lt "$BACKUP_DIR"/*.backup.* 2>/dev/null | head -$limit | while read line; do
        echo "  $line"
    done
}

# 执行回滚
rollback_to_backup() {
    local backup_file="$1"
    local target_file="$2"
    
    if [ -z "$target_file" ]; then
        # 从元数据读取原文件路径
        local meta_file="${backup_file}.meta"
        if [ -f "$meta_file" ]; then
            target_file=$(grep "原文件:" "$meta_file" | cut -d: -f2 | xargs)
        fi
    fi
    
    if [ ! -f "$backup_file" ]; then
        echo "❌ 备份文件不存在: $backup_file"
        return 1
    fi
    
    if [ -z "$target_file" ]; then
        echo "❌ 无法确定目标文件路径"
        return 1
    fi
    
    # 先备份当前状态
    backup_before_change "$target_file" "回滚前自动备份"
    
    # 执行回滚
    cp "$backup_file" "$target_file"
    echo "✅ 已回滚到: $backup_file"
    
    return 0
}

# 清理旧备份 (保留最近N天)
cleanup_old_backups() {
    local days="${1:-30}"
    echo "🧹 清理 $days 天前的备份..."
    find "$BACKUP_DIR" -name "*.backup.*" -mtime +$days -delete
    echo "✅ 清理完成"
}

# 显示用法
if [ "${1:-}" = "--help" ]; then
    echo "配置备份工具"
    echo ""
    echo "函数:"
    echo "  backup_before_change <文件路径> [描述]  - 备份文件"
    echo "  list_recent_backups [数量]              - 列出备份"
    echo "  rollback_to_backup <备份文件> [目标]    - 回滚文件"
    echo "  cleanup_old_backups [天数]              - 清理旧备份"
fi
