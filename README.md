# Moto G56 Stock Optimizer (`moto_stock_opt`)

Чистый модуль оптимизации для **Motorola Moto G56 5G (`XT2529-2` / `bogota`, Android 16 RETEU)** под **KernelSU + [`meta-overlayfs`](https://github.com/KernelSU-Modules-Repo/meta-overlayfs/releases/latest)**.

## Что делает модуль

### 1. Системные твики (`service.sh` + `system.prop`)
- **Wi-Fi 5 ГГц (`DE`):** принудительно задаёт регион `DE` (`ro.boot.wificountrycode=DE` + `cmd wifi force-country-code enabled DE`) для стабильной работы всех каналов 5 ГГц.
- **Отключение RAM Boost:** `ram_expand_size = 0` (отключает своп на UFS-накопитель).
- **Спуфинг состояния загрузчика:** `ro.boot.verifiedbootstate=green`, `ro.boot.vbmeta.device_state=locked`, `ro.boot.flash.locked=1`.
- **Подавление логгеров и телеметрии MTK/Moto/Android:**
  - Остановка модемного логгера `emdlogger`, отключение `traced`, `atrace`, `gpu_opp_logs_enable = 0`, `persist.sys.moto_perf_monitor = false`, `persist.vendor.log.tel_log_ctrl = 0`, `persist.sys.lmk.reportkills = false`.
  - Отключение фонового сканирования Wi-Fi и Bluetooth (`wifi_scan_always_enabled = 0`, `ble_scan_always_enabled = 0`), `mobile_data_always_on = 0`, уведомлений об открытых сетях, логирования запусков активностей и foreground-сервисов, персонализированной рекламы (`personalized_ad_enabled = 0`) и отправки отчётов об ошибках/APK.
- **Без навязывания вкусовщины:** модуль **не перезаписывает** частоту обновления экрана (120 Гц), анимации, размытие, таймаут экрана, звуки, виброотклик и настройки экрана блокировки.

### 2. Маскировка `AmazonAppManager`
- Скрывает системный установщик через 0-байтный OverlayFS-модуль (`system/product/priv-app/AmazonAppManager/AmazonAppManager.apk`), требующий установленного `meta-overlayfs`.

### 3. Деблоат системы (`optimize.sh`)
- **Основной профиль (`user 0`):**
  - **`UNINSTALL_LIST` (178 пакетов):** предустановленные игры (15 шт.), рекламные установщики и партнёрский спам (`dti`, `aura`, `ironsource`, `taboola`, `facebook`, `inmobi`, `brapps`, `playautoinstallext`, `smartfeed`), телеметрия Moto/MTK/Google (`motocare`, `bug2go`, `lifetimedata`, `modemstats`, `appforecast`, `ccc.notification`, `federatedcompute`, `ondevicepersonalization`), корпоративный MDM (`com.motorola.enterprise.*`), ненужные оболочки и хабы Moto (`motocit`, `demo`, `gamemode`, `spaces`, `om`, `mobiledesktop`, `Ready For`, `personalize`, `dolbyui`), операторские оверлеи и неиспользуемые сервисы (`Meet`, `Google TV`, `Digital Wellbeing`, `Android Auto`).
  - **`DISABLE_LIST` (21 пакет):** `com.google.android.as`, `payjoy.access`, `devicelockcontroller`, `ccc.ota`, `ccc.devicemanagement`, `paks.notification`, `entitlement`, `carriersettingsext`, `smart5g`, `securevault`, `safetycore`, `adservices` и др.
- **Рабочий профиль (`user 10` / Island / Shelter):**
  - **`WORK_UNINSTALL_LIST` (11 пакетов):** удаление дублей базовых приложений (Контакты, Часы, Калькулятор, Звонилка, Сообщения, Камера, Play Маркет, Мастер настройки, печать).
  - **`WORK_DISABLE_LIST` (8 пакетов):** отключение дублирующихся служб (`ccc.ota`, `ccc.devicemanagement`, `batterycare`, `thermalservice`, `sarcontrol`, `com.motorola.hce`, `com.google.android.as*`).
- **Повторный запуск:** маркер `cleaned_v9` предотвращает лишний прогон при каждой перезагрузке; при установке новых приложений можно нажать кнопку **Action** в KernelSU Manager (`optimize.sh --force`).

### 4. Тихие фоновые ограничения (`apply_hard_bg_restrict`)
Для выбранных приложений применяется официальный тихий стек без спама ошибками и циклов перезапуска:
1. Удаление из исключений Doze (`dumpsys deviceidle whitelist -<pkg>`).
2. Тихое глушение в AppOps: `RUN_ANY_IN_BACKGROUND ignore`, `RUN_IN_BACKGROUND ignore`, `WAKE_LOCK ignore`.
3. Перевод в самый жёсткий бакет энергосбережения: `am set-standby-bucket restricted` (`45`).

Приложения нормально открываются и работают вручную, но полностью спят в фоне после закрытия.

- **`HARD_BG_RESTRICT_LIST` (основной и общие профили — 46 пакетов):**
  - **Google:** Фото (`apps.photos`), Диск (`apps.docs`), Карты (`apps.maps`), Gmail (`gm`), Файлы (`nbu.files`), Документы (`editors.docs`), Презентации (`editors.slides`), Переводчик (`translate`), Photos Go (`photosgo`), Приложение Google (`googlequicksearchbox`), Google Keep (`keep`), Google Задачи (`apps.tasks`).
  - **ИИ-клиенты:** Gemini (`apps.bard`), ChatGPT (`com.openai.chatgpt`), Claude (`com.anthropic.claude`), NotebookLM (`labs.language.tailwind`).
  - **Медиа, игры и утилиты:** YouTube (`com.google.android.youtube`), YouTube Music (`com.google.android.apps.youtube.music`), Twitch, Pixiv, LibreTube, YTDLnis, LibreTorrent, Discord, Instagram, Roblox, Творческая студия YouTube, Acode (Free/Pro), Speedtest, LocalSend, Morphe Manager, TapDucky, Hide My Applist, GitHub (`com.github.android`), QuickEdit (`com.rhmsoft.edit`), Extract (`de.felixnuesse.extract`), aShell (`in.hridayan.ashell`), ZArchiver (`ru.zdevs.zarchiver`), PCAPdroid (`com.emanuelef.remote_capture`), TermRover, KeePassDX, Namida, Orb.
- **`WORK_BG_RESTRICT_LIST` (дополнительно в Рабочем профиле — 18 пакетов):**
  - RuTube (`ru.rutube.app`), VK Видео (`com.vk.vkvideo`), Wildberries (`com.wildberries.ru`), Ozon (`ru.ozon.app.android`), Магнит (`ru.tander.magnit`), Пятёрочка (`ru.pyaterochka.app.browser`), Додо Пицца (`ru.dodopizza.app`), Яндекс Еда / FoodFox (`ru.foodfox.client`), RuStore (`ru.vk.store`), Госуслуги (`ru.rostel`), СберБанк (`ru.sberbankmobile`), Mir Pay (`ru.nspk.mirpay`), Yota (`ru.yota.android`), MAX (`ru.oneme.app`), VK Мессенджер (`com.vk.im`), VK (`com.vkontakte.android`), Яндекс Браузер (`com.yandex.browser`), Яндекс Карты (`ru.yandex.yandexmaps`).

### Защищённые исключения (не трогаются модулем)
- **Система и защита батареи:** `com.motorola.actions` (ограничение зарядки 80% и базовые жесты).
- **Сеть, VPN и отладка:** `v2rayNG`, `qWDTT`, `INCY`, `ByeDPI`, `OpenFlux`, `VPN Hotspot`, `PCAPdroid`, `Termius`, `KernelSU`, `aShell You`.
- **Оплата, связь, звук и органайзер:** `Mir Pay`, `Google Wallet`, `Telegram`, `WhatsApp`, `ViPER4Android`, `Gramophone`, `ZArchiver`, `Часы`, `Календарь`, `Google Заметки`, `Google Задачи`.

## Установка
1. Установите **KernelSU** и метамодуль [`meta-overlayfs`](https://github.com/KernelSU-Modules-Repo/meta-overlayfs/releases/latest) (есть также рядом в **Releases**).
2. Установите `moto_stock_opt.zip` из раздела **Releases**.
3. Перезагрузите смартфон. После добавления новых приложений из списков выше нажмите **Action** в KernelSU Manager.
