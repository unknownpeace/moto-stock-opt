#!/system/bin/sh
MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd -P)"
[ "${0%/*}" = "$0" ] && MODDIR="."
echo "=== Moto G56 Stock Optimizer v2.0 ==="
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
echo "  qdisc: $(cat /proc/sys/net/core/default_qdisc 2>/dev/null) | top-app uclamp.min: $(cat /dev/cpuctl/top-app/cpu.uclamp.min 2>/dev/null)"
echo "  sdc sched: $(cat /sys/block/sdc/queue/scheduler 2>/dev/null) | ra: $(cat /sys/block/sdc/queue/read_ahead_kb 2>/dev/null)KB"
echo "Done!"
