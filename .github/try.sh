P=net.gcompris.full.tk
mkdir -p shots
shot(){ adb exec-out screencap -p > shots/$1.png; }
tap(){ adb shell input tap $1 $2; sleep ${3:-6}; }
adb shell wm size 1080x2340; adb shell wm density 420
adb shell settings put system accelerometer_rotation 0
adb shell settings put system user_rotation 1
adb install -g out/*.apk || exit 1
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null
sleep 40; shot 01
tap 1170 40 3; shot 02
tap 500 500 10; shot 03
adb shell input keyevent KEYCODE_BACK; sleep 5; shot 04
tap 1200 500 10; shot 05
adb shell input keyevent KEYCODE_BACK; sleep 5
tap 1900 500 10; shot 06
echo "PID $(adb shell pidof $P)"
adb logcat -d | grep -aE "FATAL|AndroidRuntime|SIGSEGV| F DEBUG| E |qml" | grep -ai "gcompris\|qml\|FATAL\|SIGSEGV" | tail -40
true
