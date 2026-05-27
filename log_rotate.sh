#!/bin/bash
# =============================================================================
# 日志收集与切割脚本
# 功能：按大小/时间切割日志、压缩归档、清理过期日志
# 用法：./log_rotate.sh [配置文件路径]
# =============================================================================

set -euo pipefail

# 默认配置
CONFIG_FILE="${1:-/etc/logrotate.d/custom/log_rotate.conf}"
SCRIPT_NAME="$(basename "$0")"
PID_FILE="/var/run/${SCRIPT_NAME}.pid"
LOG_FILE="/var/log/log_rotate.log"

# 默认参数（可被配置文件覆盖）
LOG_PATHS=""
MAX_SIZE_MB=100
MAX_DAYS=30
COMPRESS_DAYS=1
BACKUP_DIR="/var/log/archive"
DATE_FORMAT="%Y%m%d_%H%M%S"

# =============================================================================
# 工具函数
# =============================================================================

log() {
    local level="$1"
    shift
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $*"
    echo "$msg"
    [[ -d "$(dirname "$LOG_FILE")" ]] && echo "$msg" >> "$LOG_FILE"
}

info()  { log "INFO"  "$@"; }
warn()  { log "WARN"  "$@"; }
error() { log "ERROR" "$@"; }

die() {
    error "$@"
    exit 1
}

# 单实例锁
acquire_lock() {
    if [[ -f "$PID_FILE" ]]; then
        local old_pid
        old_pid=$(cat "$PID_FILE" 2>/dev/null) || true
        if [[ -n "$old_pid" ]] && kill -0 "$old_pid" 2>/dev/null; then
            die "脚本已在运行 (PID: $old_pid)"
        fi
    fi
    echo $$ > "$PID_FILE"
    trap 'rm -f "$PID_FILE"' EXIT
}

# 读取配置文件
load_config() {
    if [[ ! -f "$CONFIG_FILE" ]]; then
        warn "配置文件不存在: $CONFIG_FILE, 使用默认配置"
        return
    fi

    # 安全读取配置，忽略注释和空行
    while IFS='=' read -r key value; do
        key="$(echo "$key" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
        value="$(echo "$value" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
        [[ -z "$key" || "$key" =~ ^# ]] && continue

        case "$key" in
            LOG_PATHS)     LOG_PATHS="$value" ;;
            MAX_SIZE_MB)   MAX_SIZE_MB="$value" ;;
            MAX_DAYS)      MAX_DAYS="$value" ;;
            COMPRESS_DAYS) COMPRESS_DAYS="$value" ;;
            BACKUP_DIR)    BACKUP_DIR="$value" ;;
            DATE_FORMAT)   DATE_FORMAT="$value" ;;
        esac
    done < "$CONFIG_FILE"
}

# 人类可读的文件大小
human_size() {
    local bytes="$1"
    if (( bytes > 1073741824 )); then
        printf "%.2f GB" "$((10**3 * bytes / 1073741824))e-3"
    elif (( bytes > 1048576 )); then
        printf "%.2f MB" "$((10**3 * bytes / 1048576))e-3"
    elif (( bytes > 1024 )); then
        printf "%.2f KB" "$((10**3 * bytes / 1024))e-3"
    else
        printf "%d B" "$bytes"
    fi
}

# =============================================================================
# 核心功能
# =============================================================================

# 创建备份目录
init_backup_dir() {
    if [[ ! -d "$BACKUP_DIR" ]]; then
        mkdir -p "$BACKUP_DIR" || die "无法创建备份目录: $BACKUP_DIR"
        info "创建备份目录: $BACKUP_DIR"
    fi
}

# 切割单个日志文件
rotate_log() {
    local log_file="$1"

    if [[ ! -f "$log_file" ]]; then
        warn "日志文件不存在: $log_file"
        return 1
    fi

    local file_size
    file_size=$(stat -c%s "$log_file" 2>/dev/null || stat -f%z "$log_file" 2>/dev/null)
    local max_size_bytes=$((MAX_SIZE_MB * 1024 * 1024))

    # 检查是否需要切割（按大小）
    if (( file_size < max_size_bytes )); then
        return 0
    fi

    local filename
    filename=$(basename "$log_file")
    local timestamp
    timestamp=$(date "+$DATE_FORMAT")
    local backup_name="${filename}.${timestamp}"
    local backup_path="${BACKUP_DIR}/${backup_name}"

    # 执行切割：复制后清空原文件（不中断写入）
    cp -p "$log_file" "$backup_path" || {
        warn "复制日志失败: $log_file"
        return 1
    }

    # 清空原文件（使用 truncate 保持 inode 不变，不中断正在写入的进程）
    if command -v truncate >/dev/null 2>&1; then
        truncate -s 0 "$log_file"
    else
        : > "$log_file"
    fi

    info "已切割: $log_file ($(human_size "$file_size")) -> $backup_path"
    return 0
}

# 压缩旧日志
compress_old_logs() {
    info "开始压缩 ${COMPRESS_DAYS} 天前的日志..."

    local count=0
    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local gz_file="${file}.gz"
        [[ -f "$gz_file" ]] && continue

        gzip -9 "$file" && ((count++))
    done < <(find "$BACKUP_DIR" -maxdepth 1 -type f ! -name "*.gz" -mtime +"$COMPRESS_DAYS" 2>/dev/null)

    info "压缩完成: $count 个文件"
}

# 清理过期日志
cleanup_expired_logs() {
    info "开始清理 ${MAX_DAYS} 天前的过期日志..."

    local count=0
    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        rm -f "$file"
        ((count++))
    done < <(find "$BACKUP_DIR" -maxdepth 1 -type f -mtime +"$MAX_DAYS" 2>/dev/null)

    info "清理完成: $count 个过期文件"
}

# 统计磁盘使用
show_disk_usage() {
    local total_size
    total_size=$(du -sb "$BACKUP_DIR" 2>/dev/null | awk '{print $1}')
    local file_count
    file_count=$(find "$BACKUP_DIR" -maxdepth 1 -type f 2>/dev/null | wc -l)

    info "归档统计: ${file_count} 个文件, 占用 $(human_size "$total_size")"
}

# 按通配符展开日志路径
expand_log_paths() {
    local paths=""
    for pattern in $LOG_PATHS; do
        for file in $pattern; do
            [[ -f "$file" ]] && paths="$paths $file"
        done
    done
    echo "$paths"
}

# =============================================================================
# 主流程
# =============================================================================

main() {
    info "========== 日志切割任务开始 =========="

    acquire_lock
    load_config
    init_backup_dir

    # 展开日志路径
    local log_files
    log_files=$(expand_log_paths)

    if [[ -z "$log_files" ]]; then
        warn "未找到匹配的日志文件，请检查 LOG_PATHS 配置"
    else
        info "待处理日志文件: $log_files"

        local rotated=0
        for log_file in $log_files; do
            if rotate_log "$log_file"; then
                ((rotated++))
            fi
        done
        info "本次切割: $rotated 个文件"
    fi

    # 压缩和清理
    compress_old_logs
    cleanup_expired_logs
    show_disk_usage

    info "========== 日志切割任务结束 =========="
}

# 手动切割指定文件（命令行直接传入文件路径）
rotate_single() {
    local log_file="$1"
    LOG_PATHS="$log_file"
    init_backup_dir
    rotate_log "$log_file"
    compress_old_logs
    cleanup_expired_logs
}

# =============================================================================
# 入口
# =============================================================================

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
    cat <<'EOF'
用法: log_rotate.sh [选项|配置文件|日志文件]

选项:
  -h, --help     显示此帮助

模式1 - 配置文件模式:
  log_rotate.sh /path/to/config.conf
  读取配置文件，批量处理配置的日志路径

模式2 - 单文件切割:
  log_rotate.sh /var/log/app/myapp.log
  直接切割指定的单个日志文件

配置文件示例 (/etc/logrotate.d/custom/log_rotate.conf):
  LOG_PATHS="/var/log/nginx/*.log /var/log/app/*.log"
  MAX_SIZE_MB=100
  MAX_DAYS=30
  COMPRESS_DAYS=1
  BACKUP_DIR=/var/log/archive
EOF
    exit 0
fi

# 判断参数是文件还是配置
if [[ -n "${1:-}" ]]; then
    if [[ "$1" == *.conf || "$1" == *.cfg ]]; then
        CONFIG_FILE="$1"
        main
    elif [[ -f "$1" ]]; then
        rotate_single "$1"
    else
        die "未知参数: $1 (文件不存在或非 .conf/.cfg 配置)"
    fi
else
    main
fi
