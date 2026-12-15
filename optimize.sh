#!/system/bin/sh
STATE_DIR="/data/adb/moto_stock_opt"
CLEANED_FILE="$STATE_DIR/cleaned_v6"
LOG_FILE="$STATE_DIR/opt.log"
FORCE=0
[ "$1" = "--force" ] && FORCE=1

mkdir -p "$STATE_DIR"
touch "$CLEANED_FILE"

DISABLE_LIST="
com.google.android.adservices.api
com.payjoy.access
com.android.traceur
com.google.android.apps.carrier.carrierwifi
com.motorola.nfwlocationattribution
com.android.devicediagnostics
com.motorola.mobiledesktop.core
com.google.android.safetycore
com.motorola.securevault
com.motorola.ccc.ota
com.motorola.ccc.devicemanagement
com.motorola.paks.notification
com.motorola.android.provisioning
com.motorola.installer
com.motorola.carriersettingsext
com.motorola.entitlement
com.google.mainline.adservices
com.android.devicelockcontroller
com.motorola.smart5g
com.motorola.ccc
"

UNINSTALL_LIST="
water.sort.puzzle.game.color.sorting.free
ball.sort.puzzle.color.sorting.bubble.games
sorting.games.goods.sort.triple.match3d.puzzle.stuff
com.vitastudio.mahjong
com.playspare.watersort3d
com.oakever.tiletrip
com.nebula.rotaterings
com.king.farmheroessaga
com.puzzlegames.puzzlebrickslegend
com.king.candycrushsodasaga
com.oupeng.sugarburst
com.pixel.art.coloring.color.number
com.block.juggle
com.oakever.arrows
com.nebula.mahjongtile
com.adobe.scan.android
com.google.android.partnersetup
com.android.providers.partnerbookmarks
com.taboola.mip
com.dti.motorola
com.dti.amx
com.inmobi.weather
com.handmark.expressweather
com.indus.appstore
it.rainet.android.rainews
com.aura.oobe.motorola
com.orange.aura.oobe
com.aura.oobe.vodafone
com.ironsource.appcloud.oobe.hutchison
com.orange.update
de.telekom.tsc
com.facebook.katana
com.facebook.system
com.facebook.appmanager
com.facebook.services
com.google.android.apps.subscriptions.red
com.google.android.apps.adm
com.google.android.apps.safetyhub
com.google.android.marvin.talkback
com.google.android.accessibility.switchaccess
com.motorola.smartfeed
com.motorola.appforecast
com.motorola.ccc.notification
com.motorola.help.extlog
com.motorola.lifetimedata
com.motorola.bach.modemstats
com.motorola.wifi.motowifimetrics
com.motorola.demo
com.motorola.motocit
com.motorola.aiservices
com.motorola.genie
com.motorola.bug2go
com.motorola.brapps
com.motorola.motocare
com.motorola.android.nativedropboxagent
com.motorola.playautoinstallext
com.motorola.help
com.motorola.att.phone.extensions
com.motorola.vzw.pco.extensions.pcoreceiver
com.motorola.omadm.vzw
com.google.android.printservice.recommendation
com.google.android.videos
com.google.android.feedback
com.google.android.apps.tachyon
com.google.android.apps.wellbeing
com.google.android.tts
com.google.android.projection.gearhead
com.google.ar.core
com.google.android.apps.turbo
com.google.android.gms.location.history
com.google.ambient.streaming
com.linkedin.android
com.motorola.account
com.motorola.moto
com.motorola.gamemode
com.motorola.iotservice
com.motorola.om
com.motorola.spaces
com.motorola.securityhub
com.motorola.securityhubext
com.motorola.motosecurecore
com.motorola.mobiledesktop
com.motorola.motcameradesktop
com.motorola.systemui.desk
com.motorola.livewallpaper3
com.motorola.timeweatherwidget
com.motorola.dimo
com.motorola.enterprise.service
com.motorola.enterprise.adapter.service
com.motorola.spectrum.setup.extensions
com.motorola.attvowifi
com.motorola.contacts.preloadcontacts
android.autoinstalls.config.motorola.layout
com.motorola.android.providers.chromehomepage
com.motorola.smartmode
com.motorola.omadm.service
com.motorola.setup
com.motorola.audiorecorder
com.motorola.fmplayer
com.motorola.android.fmradio
com.solace.fifaheroes
com.fitbit.FitbitMobile
com.google.android.apps.chromecast.app
com.motorola.android.systemui.overlay.att
com.motorola.android.systemui.overlay.sprint
com.motorola.android.systemui.overlay.tmo
com.motorola.android.systemui.overlay.usc
com.motorola.android.systemui.overlay.vzw
com.motorola.systemui.overlay.dcm
com.motorola.systemui.overlay.jp
com.motorola.android.launcher.overlay.koodo
com.motorola.android.launcher.overlay.telus
com.motorola.android.launcher.overlay.vivo
com.motorola.android.launcher.overlay.amx
com.motorola.android.overlay.payjoy
com.motorola.contacts.preloadcontacts.overlay.vzw
com.motorola.setup.auto_generated_rro_product__
com.motorola.setup.overlay.dlcdisclaimer
com.motorola.setup.overlay.gemini
com.motorola.setup.overlay.pai
com.motorola.launcherconfig.overlay.amxcl
com.motorola.launcherconfig.overlay.amxco
com.motorola.launcherconfig.overlay.amxla
com.motorola.launcherconfig.overlay.amxmx
com.motorola.launcherconfig.overlay.amxpe
com.motorola.launcherconfig.overlay.oraeu
com.motorola.launcherconfig.overlay.retin
com.oem.euiccpartnerapp.overlay.att
com.oem.euiccpartnerapp.overlay.vzw
com.oem.euiccpartnerapp.overlay.cc
com.oem.euiccpartnerapp.overlay.br
com.oem.euiccpartnerapp.overlay.na
com.oem.euiccpartnerapp.overlay.retca
com.oem.euiccpartnerapp.overlay.tmo
com.android.egg
com.android.hotwordenrollment.okgoogle
com.android.hotwordenrollment.xgoogle
com.google.android.apps.setupwizard.searchselector
com.google.android.federatedcompute
com.google.android.gms.supervision
com.google.android.ondevicepersonalization.services
com.google.android.onetimeinitializer
com.mediatek.apmonitor
com.motorola.android.coresettingsext.overlay.doubletap
com.motorola.android.overlay.crystaltalkai
com.motorola.android.server.telecom.overlay.jp
com.motorola.easyprefix
com.motorola.gesture
com.motorola.hiddenmenuapp
com.motorola.safetycenter.resources.overlay
com.google.android.overlay.gmsconfig.photos
com.google.android.overlay.gmsconfig.searchselector
com.android.wifi.resources.overlay.WifiVodafoneOverlay
com.motorola.msimsettings.overlay
com.motorola.dolby.dolbyui
com.motorola.personalize
com.motorola.sstservice
com.android.printspooler
com.android.wallpaper.livepicker
com.android.cts.ctsshim
com.android.bookmarkprovider
com.android.calllogbackup
com.android.sharedstoragebackup
com.android.wallpaperbackup
com.motorola.faceunlock
com.motorola.screenshoteditor
com.motorola.android.overlay.appclone
com.motorola.android.settings.overlay.appclone
com.android.theme.font.Exo2Regular
com.android.theme.font.RobotoSlabRegular
com.android.theme.font.RookeryRegular
com.android.theme.font.SpaceGrotesk
com.android.theme.font.WorkSans
com.android.theme.icon.pebble
com.android.theme.icon.round
com.android.theme.icon.roundedrect
com.android.theme.icon.teardrop
com.android.DeviceAsWebcam
"

HARD_BG_RESTRICT_LIST="
com.openai.chatgpt
com.roblox.client
org.mozilla.firefox
com.google.android.apps.translate
com.google.android.apps.labs.language.tailwind
com.google.android.apps.docs.editors.slides
org.localsend.localsend_app
org.zwanoo.android.speedtest
app.morphe.manager
org.kaijinlab.tap_ducky
com.discord
com.google.android.apps.youtube.creator
com.google.android.apps.nbu.files
com.google.android.apps.docs
com.google.android.apps.maps
com.google.android.apps.photos
com.google.android.gm
com.google.android.apps.bard
com.google.android.googlequicksearchbox
com.google.android.ondevicepersonalization.services
com.motorola.securevault
com.google.android.apps.docs.editors.docs
com.google.android.apps.photosgo
org.frknkrc44.hma_oss
com.instagram.android
tv.twitch.android.app
jp.pxv.android
com.github.libretube
com.deniscerri.ytdl
org.proninyaroslav.libretorrent
com.foxdebug.acodefree
com.foxdebug.acode
"

WORK_UNINSTALL_LIST="
com.google.android.contacts
com.google.android.deskclock
com.google.android.calculator
com.google.android.dialer
com.google.android.apps.messaging
com.google.android.printservice.recommendation
com.android.dreams.basic
com.android.bips
com.android.vending
com.google.android.setupwizard
com.motorola.camera5
"

WORK_DISABLE_LIST="
com.motorola.ccc.ota
com.motorola.ccc.devicemanagement
com.motorola.batterycare
com.motorola.thermalservice
com.motorola.sarcontrol
com.motorola.hce
com.google.android.as
com.google.android.as.oss
"

WORK_BG_RESTRICT_LIST="
ru.rutube.app
com.vk.vkvideo
com.wildberries.ru
ru.yota.android
com.vk.im
ru.oneme.app
ru.sberbankmobile
com.yandex.browser
ru.yandex.yandexmaps
ru.tander.magnit
ru.pyaterochka.app.browser
ru.ozon.app.android
ru.vk.store
ru.rostel
com.vkontakte.android
"

apply_hard_bg_restrict() {
    _u="$1"
    _pkg="$2"
    dumpsys deviceidle whitelist "-$_pkg" >/dev/null 2>&1
    cmd appops set --user "$_u" "$_pkg" RUN_ANY_IN_BACKGROUND ignore >/dev/null 2>&1
    cmd appops set --user "$_u" "$_pkg" RUN_IN_BACKGROUND ignore >/dev/null 2>&1
    cmd appops set --user "$_u" "$_pkg" WAKE_LOCK ignore >/dev/null 2>&1
    am set-standby-bucket --user "$_u" "$_pkg" restricted >/dev/null 2>&1
}

optimize_user() {
    u="$1"
    echo "$(date): optimizing user $u" >> "$LOG_FILE"

    settings put --user "$u" secure user_setup_complete 1
    settings put --user "$u" system screen_off_timeout 120000
    settings put --user "$u" system sound_effects_enabled 0
    settings put --user "$u" system lockscreen_sounds_enabled 0
    settings put --user "$u" system dtmf_tone 0
    settings put --user "$u" system haptic_feedback_enabled 0
    settings put --user "$u" secure charging_vibration_enabled 0
    settings put --user "$u" secure lock_screen_allow_private_notifications 0
    settings put --user "$u" secure send_action_app_error 0

    for app in com.amazon.appmanager com.motorola.paks com.motorola.paks.notification com.motorola.ccc.devicemanagement com.payjoy.access; do
        cmd appops set --user "$u" "$app" RUN_IN_BACKGROUND ignore >/dev/null 2>&1
        cmd appops set --user "$u" "$app" RUN_ANY_IN_BACKGROUND ignore >/dev/null 2>&1
        cmd appops set --user "$u" "$app" POST_NOTIFICATION ignore >/dev/null 2>&1
        am set-standby-bucket --user "$u" "$app" restricted >/dev/null 2>&1
    done
    cmd appops set --user "$u" com.motorola.paks.notification WAKE_LOCK ignore >/dev/null 2>&1

    _en_pkgs=$(pm list packages -e --user "$u" 2>/dev/null | sed 's/^package://')
    _all_pkgs=$(pm list packages --user "$u" 2>/dev/null | sed 's/^package://')

    for p in $DISABLE_LIST; do
        printf '%s\n' "$_en_pkgs" | grep -qx "$p" && pm disable-user --user "$u" "$p" >/dev/null 2>&1
    done

    for p in $UNINSTALL_LIST; do
        printf '%s\n' "$_all_pkgs" | grep -qx "$p" && pm uninstall --user "$u" "$p" >/dev/null 2>&1
    done

    for p in $HARD_BG_RESTRICT_LIST; do
        printf '%s\n' "$_all_pkgs" | grep -qx "$p" && apply_hard_bg_restrict "$u" "$p"
    done

    if [ "$u" != "0" ] && { cmd user list 2>/dev/null | grep -E "UserInfo\{${u}:.*MANAGED_PROFILE" >/dev/null 2>&1 || pm list users | grep -E "UserInfo\{${u}:Work:" >/dev/null 2>&1; }; then
        for p in $WORK_UNINSTALL_LIST; do
            pm uninstall --user "$u" "$p" >/dev/null 2>&1
        done
        for p in $WORK_DISABLE_LIST; do
            pm disable-user --user "$u" "$p" >/dev/null 2>&1
        done
        for p in $WORK_BG_RESTRICT_LIST; do
            printf '%s\n' "$_all_pkgs" | grep -qx "$p" && apply_hard_bg_restrict "$u" "$p"
        done
    fi

    if ! grep -qx "$u" "$CLEANED_FILE" 2>/dev/null; then
        echo "$u" >> "$CLEANED_FILE"
    fi
}

USERS=$(pm list users | sed -n 's/.*UserInfo{\([0-9]*\):.*/\1/p')
[ -z "$USERS" ] && USERS="0"
for u in $USERS; do
    if [ "$FORCE" = 0 ] && grep -qx "$u" "$CLEANED_FILE" 2>/dev/null; then
        if ! pm list packages -e --user "$u" | grep -qE "com\.motorola\.moto|com\.aura\.oobe\.vodafone|com\.taboola\.mip"; then
            continue
        fi
    fi
    optimize_user "$u"
done
