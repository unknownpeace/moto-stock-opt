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
echo "$(date): moto_stock_opt ${VER:-v3.1} service started" > "$LOG_FILE"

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

# 2. MediaTek GED / modem logger & Moto perf monitor suppression
[ -w /sys/module/ged/parameters/gpu_opp_logs_enable ] && echo 0 > /sys/module/ged/parameters/gpu_opp_logs_enable 2>/dev/null || true
setprop ctl.stop emdlogger 2>/dev/null || true
setprop persist.sys.moto_perf_monitor false 2>/dev/null || true

# 3. Global Privacy, Telemetry & RAM Boost off (no UI/display overrides)
settings put global wifi_scan_always_enabled 0
settings put global ble_scan_always_enabled 0
settings put global mobile_data_always_on 0
settings put global wifi_networks_available_notification_on 0
settings put global activity_starts_logging_enabled 0
settings put global foreground_service_starts_logging_enabled 0
settings put global personalized_ad_enabled 0
settings put global send_action_app_error 0
settings put global upload_apk_enable 0
settings put global ram_expand_size 0

# 4. Optimize any new or uncleaned user profiles
sh "$MODDIR/optimize.sh"

echo "$(date): moto_stock_opt ${VER:-v3.1} finished cleanly" >> "$LOG_FILE"
