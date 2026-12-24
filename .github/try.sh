P=net.gcompris.full.tk
mkdir -p shots; n=10
shot(){ adb exec-out screencap -p > shots/$n.png; n=$((n+1)); }
tap(){ adb shell input tap $1 $2; sleep $3; }
adb shell settings put secure immersive_mode_confirmations confirmed
adb install -g out/*.apk || exit 1
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null
sleep 35; shot
adb shell input keyevent KEYCODE_BACK; sleep 4
for y in "$@"; do
  tap 75 $y 6; shot
  tap 400 420 14; shot
  tap 540 1170 4; shot
  adb shell input keyevent KEYCODE_BACK; sleep 5
done
echo "PID $(adb shell pidof $P)"
adb logcat -d | grep -aiE "FATAL|SIGSEGV| E .*gcompris" | cut -c1-200 | tail -25
true
