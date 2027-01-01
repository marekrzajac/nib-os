#!/system/bin/sh
# After startup, check that microG really sees this module's files. Some Zygisk modules (for example
# Play Integrity Fork) hide all Magisk module files from microG, so the hotfix would silently not work.
MODDIR=${0%/*}
until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 5; done
for i in $(seq 1 60); do P=$(pidof com.google.android.gms | cut -d' ' -f1); [ -n "$P" ] && break; sleep 5; done
[ -n "$P" ] || exit 0
if grep -q NibGmsCore "/proc/$P/mounts"; then rm -f "$MODDIR/hidden_notified"; exit 0; fi
sed -i "s|^description=.*|description=Not working: another module hides this hotfix from microG (often Play Integrity Fork). Turn that module off to use Google Cast.|" "$MODDIR/module.prop"
if [ ! -f "$MODDIR/hidden_notified" ]; then
  touch "$MODDIR/hidden_notified"
  sleep 20
  su 2000 -c "cmd notification post -S bigtext -t 'nib Cast hotfix is not working' nib_cast_hotfix 'Another Magisk module hides the hotfix from microG, often Play Integrity Fork. Turn that module off in Magisk and restart to use Google Cast.'" >/dev/null 2>&1
fi
