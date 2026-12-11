#!/system/bin/sh
MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd -P)"
[ "${0%/*}" = "$0" ] && MODDIR="."
STATE_DIR="/data/adb/moto_stock_opt"
LOG_FILE="$STATE_DIR/opt.log"

mkdir -p "$STATE_DIR"

while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 2
done
sleep 6

VER=$(sed -n 's/^version=//p' "$MODDIR/module.prop" 2>/dev/null | head -n 1)
echo "$(date): moto_stock_opt ${VER:-v2.2} service started" > "$LOG_FILE"

RP=$(command -v resetprop 2>/dev/null || echo /data/adb/ksu/bin/resetprop)
if [ -x "$RP" ]; then
    "$RP" -n ro.boot.verifiedbootstate green 2>/dev/null || true
    "$RP" -n ro.boot.vbmeta.device_state locked 2>/dev/null || true
    "$RP" -n ro.boot.flash.locked 1 2>/dev/null || true
fi

# 1. Wi-Fi 5GHz (DE)
(
    for _i in $(seq 1 20); do
        if cmd wifi force-country-code enabled DE >/dev/null 2>&1; then
            echo "$(date): wifi country DE set (try $_i)" >> "$LOG_FILE"
            break
        fi
        sleep 3
    done
) </dev/null >/dev/null 2>&1 &

# 2. Network & VM (Kernel 6.12, zero netfilter/routing touch)
[ -w /proc/sys/net/ipv4/tcp_fastopen ] && echo 3 > /proc/sys/net/ipv4/tcp_fastopen 2>/dev/null || true
[ -w /proc/sys/net/core/default_qdisc ] && echo fq_codel > /proc/sys/net/core/default_qdisc 2>/dev/null || true
[ -w /proc/sys/vm/vfs_cache_pressure ] && echo 60 > /proc/sys/vm/vfs_cache_pressure 2>/dev/null || true
[ -w /proc/sys/vm/swappiness ] && echo 60 > /proc/sys/vm/swappiness 2>/dev/null || true

# 3. UFS Storage I/O tuning (low latency, no bfq overhead)
for q in /sys/block/sd*/queue; do
    [ -d "$q" ] || continue
    [ -w "$q/read_ahead_kb" ] && echo 128 > "$q/read_ahead_kb" 2>/dev/null || true
    [ -w "$q/iostats" ] && echo 0 > "$q/iostats" 2>/dev/null || true
    [ -w "$q/add_random" ] && echo 0 > "$q/add_random" 2>/dev/null || true
    if [ -w "$q/scheduler" ] && grep -q 'mq-deadline' "$q/scheduler" 2>/dev/null; then
        echo mq-deadline > "$q/scheduler" 2>/dev/null || true
    fi
done

(
    sleep 20
    for q in /sys/block/sd*/queue; do
        [ -w "$q/read_ahead_kb" ] && echo 128 > "$q/read_ahead_kb" 2>/dev/null || true
    done
) </dev/null >/dev/null 2>&1 &

# 4. Uclamp background power cap (top-app is managed dynamically by MTK PowerHAL)
[ -w /dev/cpuctl/background/cpu.uclamp.max ] && echo 50 > /dev/cpuctl/background/cpu.uclamp.max 2>/dev/null || true
[ -w /dev/cpuctl/system-background/cpu.uclamp.max ] && echo 60 > /dev/cpuctl/system-background/cpu.uclamp.max 2>/dev/null || true

# 5. MediaTek GED / modem logger & ART statsd suppression
[ -w /sys/module/ged/parameters/gpu_opp_logs_enable ] && echo 0 > /sys/module/ged/parameters/gpu_opp_logs_enable 2>/dev/null || true
setprop ctl.stop emdlogger 2>/dev/null || true
setprop persist.device_config.runtime_native.metrics.write-to-statsd false 2>/dev/null || true

# 6. Global Display, Freezer, Privacy
settings put system peak_refresh_rate 120.0
settings put system min_refresh_rate 30.0
settings put global disable_window_blurs 1
settings put global cached_apps_freezer enabled
settings put global window_animation_scale 0.5
settings put global transition_animation_scale 0.5
settings put global animator_duration_scale 0.5
settings put global wifi_scan_always_enabled 0
settings put global ble_scan_always_enabled 0
settings put global mobile_data_always_on 0
settings put global wifi_networks_available_notification_on 0
settings put global activity_starts_logging_enabled 0
settings put global send_action_app_error 0
settings put global upload_apk_enable 0
settings put global ram_expand_size 0

for dpkg in com.motorola.brapps com.dti.motorola com.aura.oobe.motorola com.ironsource.appcloud.oobe.hutchison \
    com.motorola.ccc.ota com.motorola.ccc.devicemanagement com.motorola.paks \
    com.motorola.android.provisioning com.motorola.installer com.motorola.entitlement \
    com.motorola.carriersettingsext; do
    dumpsys deviceidle whitelist "-$dpkg" >/dev/null 2>&1
done

# 7. Optimize any new or uncleaned user profiles
sh "$MODDIR/optimize.sh"

echo "$(date): moto_stock_opt ${VER:-v2.2} finished cleanly" >> "$LOG_FILE"
