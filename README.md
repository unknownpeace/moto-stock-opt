# Moto G56 Stock Optimizer (`moto_stock_opt`)

Чистый модуль оптимизации для **Motorola Moto G56 5G (`XT2529-2` / `bogota`, Android 16 RETEU)** под **KernelSU + `meta-overlayfs`**.

## Возможности
- **Wi-Fi 5 ГГц (`DE`)**: принудительная установка региона Wi-Fi `DE` для стабильной работы всех каналов 5 ГГц (`service.sh` + `system.prop`).
- **Система и плавность**: `120 Hz` (30–120 Гц), анимации `0.5x`, `cached_apps_freezer`, отключение лишних сканирований Wi-Fi/BLE и телеметрии.
- **Тишина и батарея**: отключение лишних системных звуков и виброотклика (с сохранением вибрации клавиатуры), оптимизация фоновых ограничений.
- **Маскировка `AmazonAppManager`**: через OverlayFS (`system/product/priv-app/AmazonAppManager/AmazonAppManager.apk (0-byte overlay)`).
- **Очистка bloatware и новых профилей**: деблоат стокового мусора (`optimize.sh`) для основного и новых пользователей Android (Work Profile / Island / Shelter), плюс кнопка **Action** в KernelSU Manager для мгновенной очистки нового профиля.

## Установка
1. Установите **KernelSU** и метамодуль [`meta-overlayfs`](https://github.com/KernelSU-Modules-Repo/meta-overlayfs/releases/latest) (нужен для монтирования `product/`-оверлея; свежий `meta-overlayfs.zip` также прикреплён рядом в разделе **Releases**).
2. Установите `moto_stock_opt.zip` из раздела **Releases** (или соберите из исходников).
3. Перезагрузите смартфон.
