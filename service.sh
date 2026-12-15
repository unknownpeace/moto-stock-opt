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
echo "$(date): moto_stock_opt ${VER:-v2.7} service started" > "$LOG_FILE"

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

# 2. MediaTek GED / modem logger & ART statsd suppression
[ -w /sys/module/ged/parameters/gpu_opp_logs_enable ] && echo 0 > /sys/module/ged/parameters/gpu_opp_logs_enable 2>/dev/null || true
setprop ctl.stop emdlogger 2>/dev/null || true
cmd device_config put runtime_native metrics.write-to-statsd false >/dev/null 2>&1 || true

# 3. Global Display, Privacy & RAM Boost off
settings put system peak_refresh_rate 120.0
settings put system min_refresh_rate 30.0
settings put global disable_window_blurs 1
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

# 4. Optimize any new or uncleaned user profiles
sh "$MODDIR/optimize.sh"

echo "$(date): moto_stock_opt ${VER:-v2.7} finished cleanly" >> "$LOG_FILE"
