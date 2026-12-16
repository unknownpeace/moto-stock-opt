#!/system/bin/sh
MOD_VER=$(sed -n 's/^version=//p' "$MODPATH/module.prop" 2>/dev/null | head -n 1)
ui_print "- Installing Moto G56 Stock Optimizer ${MOD_VER:-v2.5}..."
chown -R 0:0 "$MODPATH"
find "$MODPATH" -type d -exec chmod 0755 {} +
find "$MODPATH" -type f -exec chmod 0644 {} +
chmod 0755 "$MODPATH"/*.sh
mkdir -p "$MODPATH/system/product/priv-app/AmazonAppManager"
rm -f /data/adb/moto_stock_opt/cleaned_users /data/adb/moto_stock_opt/cleaned_v2 /data/adb/moto_stock_opt/cleaned_v3 /data/adb/moto_stock_opt/cleaned_v4 /data/adb/moto_stock_opt/cleaned_v5 /data/adb/moto_stock_opt/cleaned_v6 /data/adb/moto_stock_opt/cleaned_v7 /data/adb/moto_stock_opt/cleaned_v8 /data/adb/moto_stock_opt/cleaned_v9
ui_print "- Done! Reboot to apply system.prop & overlay."
