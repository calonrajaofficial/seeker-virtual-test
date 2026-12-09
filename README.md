# seeker-virtual-test — Lab Uji Virtual Tim 19 (QA Android)

> **LAB UJI — BUKAN repo submission.** Repo ini HANYA untuk menguji aplikasi
> Android secara virtual (emulator di CI + rekaman layar). Bukan entri
> lomba, bukan repo submission Long Tail. Aplikasi Seeker yang sebenarnya
> dibangun Tim 4 di repo terpisah; repo ini hanya jalur ujinya.

## Yang dibuktikan repo ini

1. **Build APK** dari template resmi `kotlin-compose-minimal`
   (`npx solana-mobile@latest create`, Solana Mobile — Kotlin + Jetpack
   Compose + Seeker Connect).
2. **Boot emulator Android di GitHub Actions** (ubuntu-latest, KVM,
   `reactivecircus/android-emulator-runner@v2`, API 36, Pixel 7).
3. **Smoke test terekam**: install APK → luncurkan MainActivity → tap →
   screenshot → `adb screenrecord` → logcat.
4. **Rekaman + log diunggah sebagai artifact** tiap run (retensi 30 hari).

## Jalur virtual (ringkas)

| # | Jalur | Biaya | Status |
|---|-------|-------|--------|
| 1 | GitHub Actions + android-emulator-runner (ubuntu, KVM) | $0, tanpa kartu (repo publik = runner standar gratis & tanpa batas) | ✅ AKTIF — workflow ini |
| 2 | Firebase Test Lab Spark (10 virtual + 5 physical/hari) | $0, tanpa kartu | Cadangan — butuh proyek Firebase (langkah browser, lihat `docs/EVALUATION.md`) |
| 3 | Emulator software-rendered (swiftshader, tanpa KVM) | $0 | Fallback otomatis di workflow ini |
| 4 | AWS Device Farm (trial 1.000 menit, sekali saja) | $0 sekali, lalu $0,17/menit | Cadangan terakhir — butuh akun AWS |

Detail + sumber: `docs/EVALUATION.md`.

## Cara pakai

- **Jalankan uji**: push ke `main`, atau Actions → "Virtual Android Test
  (Tim 19 QA Lab)" → Run workflow.
- **Unduh rekaman**: halaman run → Artifacts → `virtual-test-recording`
  → `recordings/smoke-test.mp4` (+ `shot-*.png`, `logcat.txt`,
  `smoke-result.txt`).
- **Ganti aplikasi yang diuji** (saat APK Seeker Tim 4 siap): timpa isi
  `seeker-app/` dengan proyek Tim 4 (applicationId boleh beda — ubah
  `PKG`/`ACTIVITY` di `scripts/smoke-test.sh`), atau ubah path `APK`
  di workflow + script. Lihat `docs/HOW-TO-USE.md`.

## Batas

- `adb screenrecord` maks 180 detik per klip, tanpa audio.
- Slot uji HP user 11–12 Des tetap jadi konfirmasi akhir (khususnya
  Seeker Connect / wallet sungguhan, yang tidak bisa diuji penuh di
  emulator tanpa Seeker).
- Tidak ada biaya apa pun di jalur ini; tidak ada klaim hadiah, tidak
  ada sentuhan wallet/seed/keypair dari lab ini.

## Isi repo

- `seeker-app/` — template resmi `kotlin-compose-minimal` (apa adanya,
  belum diubah kecuali untuk lab).
- `.github/workflows/virtual-test.yml` — workflow CI.
- `scripts/smoke-test.sh` — smoke test + rekaman.
- `docs/` — evaluasi jalur, cara pakai, paket riset skill.
