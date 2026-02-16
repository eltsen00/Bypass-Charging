SKIPUNZIP=0

# 定义目标路径
TARGET="/sys/class/qcom-battery/night_charging"

# 检查目标文件是否存在
ui_print "- 正在检查旁路充电接口..."
if [ ! -f "$TARGET" ]; then
  ui_print "! 错误: 未找到 $TARGET"
  ui_print "! 您的内核不支持此旁路充电接口"
  abort
else
  ui_print "- 检测到支持的接口"
fi

# 设置权限
ui_print "- 正在设置权限..."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755