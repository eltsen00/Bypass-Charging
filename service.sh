#!/system/bin/sh
MODDIR=${0%/*}

# 定义 prop 文件路径变量
MODULE_PROP="$MODDIR/module.prop"
TARGET="/sys/class/qcom-battery/night_charging"

update_module_description() {
    local status_message=$1
    sed -i "/^description=/c\description=${status_message}" "${MODULE_PROP}"
}

# 等待系统启动
sleep 30

while true; do
    # 场景 1: 模块被禁用 (存在 disable 文件)
    if [ -f "$MODDIR/disable" ]; then
        # 解锁权限
        chmod 666 "$TARGET" 2>/dev/null
        if [ "$(cat "$TARGET")" != "0" ]; then
            echo "0" > "$TARGET"
            update_module_description "🔴 已暂停 (恢复正常充电)"
        fi
        
    # 场景 2: 模块正常工作 (无 disable 文件)
    else
        # 开启夜间模式 (旁路/停止充电)
        
        # 解锁权限
        chmod 666 "$TARGET" 2>/dev/null
        if [ "$(cat "$TARGET")" != "1" ]; then
            echo "1" > "$TARGET"
            update_module_description "🟢 运行中 (80%旁路生效)"
        fi

        # 锁定权限 (防止系统改回)
        chmod 440 "$TARGET" 2>/dev/null
    fi

    # 循环检查间隔 (30秒)
    sleep 30
done
