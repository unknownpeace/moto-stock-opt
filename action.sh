#!/system/bin/sh
MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd -P)"
[ "${0%/*}" = "$0" ] && MODDIR="."
VER=$(sed -n 's/^version=//p' "$MODDIR/module.prop" 2>/dev/null | head -n 1)
echo "=== Moto G56 Stock Optimizer ${VER:-v3.4} ==="
echo "[1/4] Setting Wi-Fi Country Code = DE..."
cmd wifi force-country-code enabled DE
cmd wifi get-country-code

echo "[2/4] Force-cleaning user profiles & work duplicates..."
sh "$MODDIR/optimize.sh" --force

echo "[3/4] Running storage trim..."
sm fstrim >/dev/null 2>&1 && echo "  fstrim: OK"

echo "[4/4] Status:"
for u in $(pm list users | sed -n 's/.*UserInfo{\([0-9]*\):.*/\1/p'); do
    cnt=$(pm list packages -e --user "$u" | wc -l)
    echo "  User $u: $cnt active packages"
done
echo "  ram_expand: $(settings get global ram_expand_size 2>/dev/null) | moto_perf_monitor: $(getprop persist.sys.moto_perf_monitor) | gpu_opp_logs: $(cat /sys/module/ged/parameters/gpu_opp_logs_enable 2>/dev/null) | emdlogger: $(getprop init.svc.emdlogger)"
echo "Done!"
