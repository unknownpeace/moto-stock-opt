#!/system/bin/sh
MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd -P)"
[ "${0%/*}" = "$0" ] && MODDIR="."
VER=$(sed -n 's/^version=//p' "$MODDIR/module.prop" 2>/dev/null | head -n 1)
echo "=== Moto G56 Stock Optimizer ${VER:-v2.2} ==="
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
echo "  qdisc: $(cat /proc/sys/net/core/default_qdisc 2>/dev/null) | bg uclamp.max: $(cat /dev/cpuctl/background/cpu.uclamp.max 2>/dev/null) | emdlogger: $(getprop init.svc.emdlogger)"
for q in /sys/block/sd*/queue; do
    [ -d "$q" ] || continue
    d="${q#/sys/block/}"; d="${d%/queue}"
    echo "  $d: sched=$(cat "$q/scheduler" 2>/dev/null) | ra=$(cat "$q/read_ahead_kb" 2>/dev/null)KB"
done
echo "Done!"
