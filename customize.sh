#!/system/bin/sh
MOD_VER=$(sed -n 's/^version=//p' "$MODPATH/module.prop" 2>/dev/null | head -n 1)
ui_print "- Installing Moto G56 Stock Optimizer ${MOD_VER:-v3.4}..."
chown -R 0:0 "$MODPATH"
find "$MODPATH" -type d -exec chmod 0755 {} +
find "$MODPATH" -type f -exec chmod 0644 {} +
chmod 0755 "$MODPATH"/*.sh
mkdir -p "$MODPATH/system/product/priv-app/AmazonAppManager"
rm -f /data/adb/moto_stock_opt/cleaned_*
ui_print "- Done! Reboot to apply system.prop & overlay."
