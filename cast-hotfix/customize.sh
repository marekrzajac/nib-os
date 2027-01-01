NIBV=$(getprop ro.nib.version)
case "$NIBV" in
  ""|1.0|1.0.*|1.1|1.1-*) abort "! Needs nib os 1.2 or newer (this phone: ${NIBV:-not nib os})" ;;
esac
[ -f /system/priv-app/NibGmsCore/NibGmsCore.apk ] || abort "! microG is not where nib os puts it"
set_perm_recursive "$MODPATH/system" 0 0 0755 0644
if [ -d /data/adb/modules/playintegrityfix/zygisk ] && [ ! -f /data/adb/modules/playintegrityfix/disable ] && [ ! -f /data/adb/modules/playintegrityfix/remove ]; then
  ui_print "! Play Integrity Fork is on. It hides Magisk modules from microG,"
  ui_print "! so this hotfix will not work until you turn it off."
fi
ui_print "- nib os $NIBV"
ui_print "- Restart to turn on Google Cast. Turn this module off in Magisk to go back to official microG."
