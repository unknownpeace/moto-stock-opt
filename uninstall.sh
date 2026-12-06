#!/system/bin/sh
MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd -P)"
[ "${0%/*}" = "$0" ] && MODDIR="."

for prop in persist.traced.enable persist.vendor.log.tel_log_ctrl persist.sys.moto_perf_monitor persist.sys.lmk.reportkills; do
    resetprop --delete "$prop" >/dev/null 2>&1 || true
done

settings put global window_animation_scale 1.0 >/dev/null 2>&1 || true
settings put global transition_animation_scale 1.0 >/dev/null 2>&1 || true
settings put global animator_duration_scale 1.0 >/dev/null 2>&1 || true
settings put global disable_window_blurs 0 >/dev/null 2>&1 || true
settings put global upload_apk_enable 1 >/dev/null 2>&1 || true
settings put global send_action_app_error 1 >/dev/null 2>&1 || true

for p in com.google.android.adservices.api com.payjoy.access com.android.traceur \
    com.google.android.apps.carrier.carrierwifi com.motorola.nfwlocationattribution \
    com.android.devicediagnostics com.motorola.mobiledesktop.core com.google.android.safetycore \
    com.motorola.securevault com.motorola.ccc.ota com.motorola.ccc.devicemanagement \
    com.motorola.paks.notification com.motorola.android.provisioning com.motorola.installer \
    com.motorola.carriersettingsext com.motorola.entitlement com.motorola.appdirectedsmsproxy; do
    pm enable --user 0 "$p" >/dev/null 2>&1 || true
done

rm -rf /data/adb/moto_stock_opt
