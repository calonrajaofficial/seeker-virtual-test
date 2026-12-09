# Evaluasi jalur virtual Android gratis — Tim 19 QA Lab
Tanggal: 2026-12-09. Syarat: $0, tanpa kartu kredit, bisa rekam layar.
VM tim TIDAK BISA menjalankan emulator langsung (tanpa /dev/kvm, tanpa
flag vmx/svm, RAM bebas ~675 MB) — karena itu semua jalur di bawah ini
berjalan di CI/cloud, bukan di VM ini.

## 1. GitHub Actions + android-emulator-runner — JALUR UTAMA ✅

- **Cara**: `reactivecircus/android-emulator-runner@v2` (rilis terbaru
  v2.38.0, Jul 2026) di runner `ubuntu-latest`. Action ini memasang SDK,
  membuat AVD, mem-boot emulator, menjalankan script, lalu mematikan
  emulator. README-nya menyatakan runner Ubuntu kini direkomendasikan
  (2–3× lebih cepat dari macOS) karena mendukung KVM hardware
  acceleration; macOS memakai Hypervisor.Framework.
- **Biaya**: $0. GitHub Docs (billing): "Use of the standard
  GitHub-hosted runners is free for public repositories" — gratis dan
  tanpa batas menit untuk repo publik dengan standard runner. Repo ini
  publik, jadi tidak menyentuh kuota apa pun. (Repo privat: $12/bulan
  di plan Free — tidak relevan di sini.)
- **Kartu kredit**: tidak dibutuhkan.
- **Rekam layar**: ya — `adb shell screenrecord` di dalam emulator
  (MP4, maks 180 detik/klip, tanpa audio) + `adb screencap` PNG.
  Direkam di `scripts/smoke-test.sh`, diunggah via
  `actions/upload-artifact@v4`.
- **Keandalan**: tinggi — pola standar industri untuk instrumented test
  Android di CI; AVD snapshot di-cache antar run.
- **Risiko**: boot emulator kadang lambat di run pertama (cold AVD);
  mitigasi: cache AVD + `timeout-minutes: 45`. Bila KVM tidak tersedia
  di runner, emulator tetap jalan software-rendered
  (`-gpu swiftshader_indirect`) — lebih lambat, tapi jalan.
- **Sumber**:
  - https://raw.githubusercontent.com/approved-3rd-party-actions/android-emulator-runner/main/README.md
  - https://docs.github.com/en/billing/concepts/product-billing/github-actions

## 2. Firebase Test Lab (Spark plan) — CADANGAN #1

- **Cara**: upload APK + test (instrumentation / Robo) ke device virtual
  & fisik Google via `gcloud` / Firebase console. Setiap run mengembalikan
  video, screenshot, dan log.
- **Biaya**: $0 di Spark plan (no-cost): **10 test virtual + 5 test fisik
  per hari** (total 15/hari per proyek). Blaze: 60 menit virtual + 30
  menit fisik gratis/hari, lalu $1/jam virtual, $5/jam fisik.
- **Kartu kredit**: tidak dibutuhkan untuk Spark.
- **Rekam layar**: ya — video + screenshot otomatis tiap run.
- **Keandalan**: tinggi, device Google asli. **TAPI: DEPRECATED —
  Google menutup Test Lab 30 September 2027.** Masih bisa dipakai
  untuk deadline 15 Des 2026, tapi bukan rumah permanen.
- **Yang belum bisa dilakukan dari VM ini**: membuat proyek Firebase /
  mengaktifkan Test Lab butuh console browser + akun Google (langkah
  manual, lihat "Langkah browser yang tersisa" di bawah). Karena itu
  jalur ini cadangan, bukan utama.
- **Sumber**:
  - https://firebase.google.com/docs/test-lab/usage-quotas-pricing
  - https://checkops.com/tools/firebase-test-lab (status deprecated)

## 3. Emulator headless software-rendered di runner Linux — FALLBACK DALAM JALUR #1

- **Cara**: sama seperti jalur #1, tapi tanpa KVM — emulator memakai
  SwiftShader (rendering CPU). Sudah diaktifkan sebagai
  `emulator-options: -gpu swiftshader_indirect` di workflow.
- **Biaya**: $0 (bagian dari run GitHub Actions yang sama).
- **Keandalan**: sedang — boot 2–5× lebih lambat, animasi dimatikan
  (`disable-animations: true`) untuk kestabilan. Cukup untuk smoke test
  dan rekaman; tidak ideal untuk test berat/animasi.
- **Rekam layar**: ya, sama seperti jalur #1.

## 4. Device farm cloud tier gratis lain — CADANGAN #2/#3

| Layanan | Gratisnya | Penilaian |
|---|---|---|
| AWS Device Farm | Trial SATU KALI 1.000 device-minutes (promo; normal 250), lalu $0,17/menit | Butuh akun AWS (biasanya kartu saat daftar). Sekali pakai, tidak berulang. Cadangan terakhir. |
| Revyl | Free plan: 1.200 device-minutes/bulan, tanpa kartu, 2 device paralel | Layanan baru (2026), belum terverifikasi tim. Perlu daftar akun. Belum diuji. |
| BrowserStack / Sauce Labs / Kobiton | Hanya free trial singkat | Trial berbatas waktu, bukan tier gratis permanen. Tidak dipakai. |

- **Sumber**: https://aws.amazon.com/device-farm/pricing/,
  https://aws.amazon.com/device-farm/faqs,
  https://revyl.com/compare/mobile-device-clouds-compared/

## Keputusan

**Jalur #1 dibangun dan dibuktikan end-to-end di repo ini.**
Jalur #3 menyatu di dalamnya sebagai fallback. Jalur #2 siap dipakai
bila diperlukan (langkah browser di bawah). Jalur #4 hanya bila #1–#3
gagal semua — dan AWS butuh keputusan user dulu karena pendaftaran
akunnya memakai kartu.

## Langkah browser yang tersisa (untuk parent — bukan untuk subagent ini)

1. **Firebase Test Lab (bila mau cadangan #1 diaktifkan)**:
   - Buka https://console.firebase.google.com → buat proyek baru
     (nama mis. `seeker-virtual-test`, tanpa Google Analytics) →
     Build → Test Lab → jalankan 1 Robo test dengan APK debug dari
     artifact CI ini. Tanpa kartu kredit (tetap di Spark plan —
     JANGAN upgrade ke Blaze).
   - Bila sudah ada proyek: beri tahu Tim 19 project ID-nya agar
     workflow `firebase-test-lab.yml` bisa ditambahkan (butuh
     service-account key — dibuat di console, disimpan sebagai
     GitHub secret oleh user/parent, BUKAN oleh subagent ini).
2. **Tidak ada langkah browser untuk jalur #1** — semuanya sudah
   jalan otomatis di CI.
