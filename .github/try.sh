P=net.gcompris.full.tk
mkdir -p shots; n=10
shot(){ adb exec-out screencap -p > shots/$n.png; n=$((n+1)); }
tap(){ adb shell input tap $1 $2; sleep $3; }
adb shell settings put secure immersive_mode_confirmations confirmed
adb install -g out/*.apk || exit 1
sleep 45
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null
sleep 35; shot
adb shell input keyevent KEYCODE_BACK; sleep 4
for y in "$@"; do
  tap 75 $y 6; shot
  tap 400 420 16; shot
  adb shell input keyevent KEYCODE_BACK; sleep 6
  tap 680 420 16; shot
  adb shell input keyevent KEYCODE_BACK; sleep 6
done
echo "PID $(adb shell pidof $P)"
adb logcat -d | grep -aiE "FATAL|SIGSEGV| E .*gcompris" | cut -c1-200 | tail -25
true
