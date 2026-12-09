# Cara pakai lab virtual ini — Tim 19 QA

## Menjalankan satu run uji

1. Push apa pun ke branch `main`, atau buka tab **Actions** →
   "Virtual Android Test (Tim 19 QA Lab)" → **Run workflow**.
2. Tunggu run selesai (±10–20 menit di run pertama karena unduh
   Gradle + dependensi; run berikut lebih cepat berkat cache AVD).
3. Buka halaman run → **Artifacts** → `virtual-test-recording` → unduh ZIP.
   Isinya:
   - `recordings/smoke-test.mp4` — rekaman layar emulator (1280×720)
   - `recordings/shot-launch.png`, `shot-tap.png`, `shot-back.png`
   - `recordings/smoke-result.txt` — ringkasan tiap langkah (INSTALL /
     LAUNCH / RECORD / INSTRUMENTED)
   - `recordings/logcat.txt`, `dumpsys-package.txt`,
     `instrumented-test.log`
   - `app-debug.apk` — APK yang diuji
   - `test-results/` + `reports/` — hasil instrumented test

## Mengganti aplikasi yang diuji (saat APK Seeker Tim 4 siap)

Opsi A — timpa template (disarankan bila Tim 4 memakai Kotlin/Compose):
1. Hapus isi `seeker-app/` dan salin proyek Tim 4 ke sana.
2. Pastikan `./gradlew :app:assembleDebug` berhasil di proyek itu.
3. Ubah `PKG` dan `ACTIVITY` di `scripts/smoke-test.sh` sesuai
   `applicationId` + MainActivity Tim 4.
4. Push — workflow jalan otomatis.

Opsi B — uji APK jadi tanpa source:
1. Letakkan APK di `seeker-app/app-debug.apk` (atau ubah path `APK`
   di workflow + `scripts/smoke-test.sh`).
2. Lewati langkah build (beri komentar pada step "Build debug APK").
3. Ubah `PKG`/`ACTIVITY` di script.

## Menambah skenario uji

- Edit `scripts/smoke-test.sh`: tambah `adb shell input tap x y`,
  `input swipe`, `input text`, lalu `screencap` sesudah tiap langkah.
- Rekaman dibatasi 180 detik per klip (`screenrecord`); untuk skenario
  lebih panjang, pecah jadi beberapa klip `smoke-test-1.mp4`,
  `smoke-test-2.mp4`, dst.
- Instrumented test (Espresso/Compose) tinggal ditambah di
  `seeker-app/app/src/androidTest/` — workflow sudah menjalankan
  `connectedDebugAndroidTest`.

## Checklist sebelum 10 Des (kill-switch)

- [ ] Run CI pertama hijau + rekaman MP4 bisa diputar (repo ini).
- [ ] APK Seeker Tim 4 masuk ke repo ini (Opsi A/B) dan run hijau.
- [ ] JSON snapshot publik untuk data 3 layar (tanpa key) tersedia.
- [ ] Slot HP 11 Des: smoke test fisik. 12 Des: rekam video demo.
