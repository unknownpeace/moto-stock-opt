#!/system/bin/sh
ui_print "- Installing Moto G56 Stock Optimizer v2.0..."
chown -R 0:0 "$MODPATH"
find "$MODPATH" -type d -exec chmod 0755 {} +
find "$MODPATH" -type f -exec chmod 0644 {} +
chmod 0755 "$MODPATH"/*.sh
mkdir -p "$MODPATH/system/product/priv-app/AmazonAppManager"
rm -f /data/adb/moto_stock_opt/cleaned_users /data/adb/moto_stock_opt/cleaned_v2
ui_print "- Done! Reboot to apply system.prop & overlay."
