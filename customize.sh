mkdir -p "$MODPATH/system"

HAS_META=0
[ -d /data/adb/metamodule ] && HAS_META=1
for p in /data/adb/modules/*/module.prop; do
    [ -f "$p" ] && grep -q '^metamodule=1' "$p" 2>/dev/null && HAS_META=1
done

if [ "$HAS_META" = 0 ]; then
    ui_print "! Внимание: в KernelSU не найден метамодуль (meta-overlayfs)."
    ui_print "! Без него overlay для product/app/AmazonAppManager не смонтируется."
    ui_print "! Установите meta-overlayfs.zip из раздела Releases."
fi
