#!/system/bin/sh
# Runs before Magisk puts the module's files in place, so /system still shows nib os' own microG.
MODDIR=${0%/*}
ORIG=/system/priv-app/NibGmsCore/NibGmsCore.apk
BASE=9538d04e2a9dec0d4bc6bf1fdc6f10fa1d538633b5c2bef828f4225ab3fe2390   # official microG 0.3.19
BB=/data/adb/magisk/busybox
NORMAL="Adds Google Cast to microG on nib os 1.2 or newer, using the not yet merged microG Cast fix. Turns itself off once nib os ships a microG with Cast built in."
describe() { sed -i "s|^description=.*|description=$1|" "$MODDIR/module.prop"; }
notify() {
  mkdir -p /data/adb/service.d
  N=/data/adb/service.d/nib_cast_hotfix_notice.sh
  printf '%s\n' '#!/system/bin/sh' \
    'until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 5; done' 'sleep 20' \
    "su 2000 -c \"cmd notification post -S bigtext -t '$1' nib_cast_hotfix '$2'\" >/dev/null 2>&1" \
    'rm -f "$0"' > $N
  chmod 755 $N
}
SHA=$($BB sha256sum "$ORIG" | cut -d' ' -f1)
if [ "$SHA" = "$BASE" ]; then describe "$NORMAL"; exit 0; fi
if $BB unzip -p "$ORIG" 'classes*.dex' 2>/dev/null | $BB grep -q cxless_client_minimal; then
  touch "$MODDIR/disable"
  describe "Turned off: nib os now has a microG with Google Cast built in. You can remove this module."
  notify "nib Cast hotfix turned off" "nib os now has a microG with Google Cast built in, so the hotfix switched itself off. You can remove it in Magisk."
  exit 0
fi
describe "Heads-up: nib os has a newer microG without Cast. This hotfix still runs microG 0.3.19. Update the hotfix, or turn it off to use the newer microG."
if [ "$(cat "$MODDIR/seen_sha" 2>/dev/null)" != "$SHA" ]; then
  echo "$SHA" > "$MODDIR/seen_sha"
  notify "nib Cast hotfix: microG was updated" "nib os now has a newer microG, but it does not include Cast yet. The hotfix is still on, with an older microG. Update the hotfix when you can, or turn it off in Magisk to use the newer microG."
fi
