#!/usr/bin/env bash
# Smoke test terekam untuk Tim 19 QA Lab.
# Dijalankan DI DALAM sesi emulator oleh android-emulator-runner
# (cwd = root repo). Langkah:
#   1. mulai adb screenrecord (maks 180 dtk per panggilan, video saja)
#   2. install APK debug, luncurkan MainActivity
#   3. tap tengah layar (tombol Seeker Connect), screenshot tiap langkah
#   4. hentikan rekaman dengan SIGINT agar MP4 ter-finalisasi
#   5. jalankan instrumented test bawaan template (best-effort)
#   6. tarik rekaman + screenshot + logcat ke recordings/
# Semua kegagalan dicatat, bukan disembunyikan: script selalu exit 0 agar
# langkah upload-artifact tetap jalan; hasil tiap langkah ada di
# recordings/smoke-result.txt.
set -u

APK="seeker-app/app/build/outputs/apk/debug/app-debug.apk"
PKG="com.seeker_app"
ACTIVITY="$PKG/.MainActivity"
OUT="recordings"
mkdir -p "$OUT"

{
echo "== smoke-test mulai: $(date -u +%FT%TZ) =="
echo "APK: $APK"
ls -la "$APK" || echo "APK TIDAK DITEMUKAN"

adb wait-for-device
adb devices

# 1. Rekaman layar (background). --time-limit 170 < maks 180 dtk.
# Perbaikan run #1 (2026-12-09): root /sdcard DITOLAK di API 36
# ("Operation not permitted") — rekam ke /data/local/tmp.
adb shell screenrecord --size 1280x720 --bit-rate 6000000 --time-limit 170 /data/local/tmp/smoke-test.mp4 &
sleep 2

# 2. Install + luncurkan.
if adb install -r -g "$APK"; then
  echo "INSTALL: OK"
else
  echo "INSTALL: GAGAL"
fi
adb shell pm list packages | grep -F "$PKG" > "$OUT/installed.txt" || echo "PAKET TIDAK TERDAFTAR"
adb shell am start -W -n "$ACTIVITY" || echo "LAUNCH: GAGAL"
sleep 12
adb shell screencap -p /sdcard/shot-launch.png
adb pull /sdcard/shot-launch.png "$OUT/shot-launch.png" || echo "PULL shot-launch GAGAL"

# 3. Interaksi: tap tengah layar (area tombol Connect), lalu back.
adb shell input tap 540 1200
sleep 5
adb shell screencap -p /sdcard/shot-tap.png
adb pull /sdcard/shot-tap.png "$OUT/shot-tap.png" || echo "PULL shot-tap GAGAL"
adb shell input keyevent 4
sleep 3
adb shell screencap -p /sdcard/shot-back.png
adb pull /sdcard/shot-back.png "$OUT/shot-back.png" || echo "PULL shot-back GAGAL"

# 4. Hentikan rekaman dengan SIGINT (killall ada di toybox emulator).
adb shell "killall -2 screenrecord" 2>/dev/null \
  || adb shell "pkill -INT screenrecord" 2>/dev/null \
  || echo "STOP-RECORD: killall/pkill tidak tersedia, rekaman berhenti sendiri di time-limit"
sleep 6
adb shell ls -l /data/local/tmp/smoke-test.mp4 || echo "MP4 TIDAK ADA di /data/local/tmp"
adb pull /data/local/tmp/smoke-test.mp4 "$OUT/smoke-test.mp4" && echo "RECORD: OK" || echo "RECORD: GAGAL"

# 5. Instrumented test bawaan template (best-effort, jangan gagalkan run).
# Perbaikan run #1 (2026-12-09): UTP gagal INSTALL_FAILED_UPDATE_INCOMPATIBLE
# karena aplikasi sudah terpasang dari smoke test — uninstall dulu.
adb uninstall "$PKG" 2>/dev/null || echo "UNINSTALL: aplikasi belum/tidak terpasang (lanjut)"
echo "== instrumented test (best-effort) =="
if (cd seeker-app && ./gradlew :app:connectedDebugAndroidTest --stacktrace > ../"$OUT"/instrumented-test.log 2>&1); then
  echo "INSTRUMENTED: LULUS"
else
  echo "INSTRUMENTED: GAGAL (lihat instrumented-test.log)"
fi

# 6. Log + info perangkat.
adb logcat -d > "$OUT/logcat.txt" 2>/dev/null || echo "LOGCAT GAGAL"
adb shell getprop ro.build.version.release > "$OUT/device-android-version.txt" 2>/dev/null || true
adb shell dumpsys package "$PKG" > "$OUT/dumpsys-package.txt" 2>/dev/null || true
echo "== smoke-test selesai: $(date -u +%FT%TZ) =="
} 2>&1 | tee "$OUT/smoke-result.txt"

ls -la "$OUT/"
exit 0
