#!/bin/bash
#
# 进度反馈工具 - 用于长时间任务的进度显示
# 使用方法: source scripts/progress.sh && progress_init "任务名称"
#

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 进度条宽度
PROGRESS_WIDTH=40

# 初始化进度
progress_init() {
    local task_name="$1"
    echo ""
    echo -e "${BLUE}▶${NC} $task_name"
    echo ""
    export PROGRESS_TASK="$task_name"
    export PROGRESS_START_TIME=$(date +%s)
}

# 更新进度 (0-100)
progress_update() {
    local percent=$1
    local message="${2:-}"
    local elapsed=$(( $(date +%s) - ${PROGRESS_START_TIME:-0} ))
    
    # 计算进度条
    local filled=$(( percent * PROGRESS_WIDTH / 100 ))
    local empty=$(( PROGRESS_WIDTH - filled ))
    
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done
    
    # 格式化时间
    local time_str=""
    if [ $elapsed -lt 60 ]; then
        time_str="${elapsed}s"
    else
        time_str="$((elapsed/60))m$((elapsed%60))s"
    fi
    
    # 清除上一行并打印新进度
    printf "\r\033[K"
    printf "${BLUE}[%s]${NC} %3d%% %s" "$bar" "$percent" "$time_str"
    
    if [ -n "$message" ]; then
        printf " - %s" "$message"
    fi
    
    # 如果完成，换行
    if [ "$percent" -eq 100 ]; then
        echo ""
        echo -e "${GREEN}✓${NC} 完成 (${time_str})"
        echo ""
    fi
}

# 步骤标记
progress_step() {
    local step_num=$1
    local total_steps=$2
    local message="$3"
    local percent=$(( step_num * 100 / total_steps ))
    
    echo -e "${YELLOW}  Step $step_num/$total_steps:${NC} $message"
    progress_update $percent "正在执行..."
}

# 成功标记
progress_success() {
    local message="${1:-操作成功}"
    progress_update 100 "$message"
}

# 错误标记
progress_error() {
    local message="$1"
    echo ""
    echo -e "${RED}✗ 错误:${NC} $message"
    echo ""
}

# 示例用法
if [ "${1:-}" = "demo" ]; then
    echo "演示进度条功能..."
    progress_init "测试长时间任务"
    
    for i in {1..10}; do
        progress_step $i 10 "执行子任务 $i"
        sleep 0.5
    done
    
    progress_success "所有任务完成"
fi
