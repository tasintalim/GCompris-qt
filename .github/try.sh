P=net.gcompris.full.tk
mkdir -p shots
shot(){ adb exec-out screencap -p > shots/$1.png; }
tap(){ adb shell input tap $1 $2; sleep ${3:-6}; }
adb shell wm size
adb install -g out/*.apk || exit 1
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null
sleep 35; shot 01
adb shell input keyevent KEYCODE_BACK; sleep 4; shot 02
tap 80 350 5; shot 03
tap 540 500 10; shot 04
echo "PID $(adb shell pidof $P)"
adb logcat -d | grep -aiE "FATAL|SIGSEGV|OpenGL|EGL|GLES|RHI" | cut -c1-200 | tail -25
true
