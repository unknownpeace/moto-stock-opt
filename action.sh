#!/system/bin/sh
MODDIR=${0%/*}
echo "=== Moto G56 Stock Optimizer ==="
echo "[1/3] Setting Wi-Fi Country Code = DE..."
cmd wifi force-country-code enabled DE
cmd wifi get-country-code

echo "[2/3] Checking & cleaning user profiles..."
sh "$MODDIR/optimize.sh"

echo "[3/3] Status:"
for u in $(pm list users | sed -n 's/.*UserInfo{\([0-9]*\):.*/\1/p'); do
    cnt=$(pm list packages -e --user "$u" | wc -l)
    echo "  User $u: $cnt active packages"
done
echo "Done!"
