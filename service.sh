#!/system/bin/sh
MODDIR=${0%/*}
STATE_DIR="/data/adb/moto_stock_opt"
LOG_FILE="$STATE_DIR/opt.log"

mkdir -p "$STATE_DIR"

while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 2
done
sleep 6

echo "$(date): moto_stock_opt service started" > "$LOG_FILE"

# 1. Wi-Fi 5GHz (DE) — wait briefly until wifi service is ready, then exit
(
    for _i in $(seq 1 20); do
        if cmd wifi force-country-code enabled DE >/dev/null 2>&1; then
            echo "$(date): wifi country DE set (try $_i)" >> "$LOG_FILE"
            break
        fi
        sleep 3
    done
) </dev/null >/dev/null 2>&1 &

# 2. TCP FastOpen
if [ -w /proc/sys/net/ipv4/tcp_fastopen ]; then
    echo 3 > /proc/sys/net/ipv4/tcp_fastopen 2>/dev/null
fi

# 3. Global Display, Freezer, Privacy (NO GPS changes, keeps keyboard vibro)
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
for dpkg in com.motorola.brapps com.dti.motorola com.aura.oobe.motorola com.ironsource.appcloud.oobe.hutchison; do
    dumpsys deviceidle whitelist "-$dpkg" >/dev/null 2>&1
done

# 4. Optimize any new or uncleaned user profiles once
sh "$MODDIR/optimize.sh"

# 5. Lightweight storage & ART cleanup
sm fstrim >/dev/null 2>&1
pm art cleanup >/dev/null 2>&1

echo "$(date): moto_stock_opt finished cleanly (no background loop)" >> "$LOG_FILE"
