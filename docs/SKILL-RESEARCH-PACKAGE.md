# Paket Riset Skill — Tim 19 QA Lab (bahan, BUKAN skill jadi)

> Perintah user 11:33 WIB: bila ada skill yang kurang, BENTUK TIM dan
> CARI SKILL BARU — jangan jadikan kekurangan skill alasan berhenti.
> Dokumen ini HANYA paket riset (tautan + ringkasan bahan). Formalisasi
> skill tetap lewat jalur W-TERAP + Satpam + §8 SETELAH submit; JANGAN
> membangun skill di luar jalur itu. Tidak ada file skill baru dibuat
> di sini.

## Skill yang SUDAH ADA di tim (verifikasi dari disk, 2026-12-09)

- `android-mastery`, `kotlin-mastery` — WAJIB §8 (build aplikasi).
- `browser-testing-mastery` — Playwright/Selenium (web, bukan emulator).
- `web-bug-hunting-mastery` — HackerOne/Bugcrowd (bukan QA Android).
- `hackathon-demo-video-mastery`, `devpost-demo-video-mastery` —
  formula video demo (dipakai untuk video 12 Des).
- `solana-mobile` (skill resmi Solana Mobile, via docs.solanamobile.com)
  — scaffolding, emulator, wallet APK, validator lokal.

## Celah yang diisi paket riset ini

| # | Celah | Bahan riset (di bawah) |
|---|-------|------------------------|
| S1 | Pengujian virtual / emulator di CI | R1, R2, R3 |
| S2 | Perekaman layar + screenshot otomatis (adb) | R4, R5 |
| S3 | Seeker Connect (Kotlin) | R6 |
| S4 | Publikasi dApp Store (KYC, APK release, aset listing) | R7, R8 |
| S5 | Firebase Test Lab / device farm gratis | R9, R10 |

## Bahan riset (terverifikasi 2026-12-09)

### R1 — android-emulator-runner (GitHub Action, ReactiveCircus)
- Repo: https://github.com/ReactiveCircus/android-emulator-runner
- README: https://raw.githubusercontent.com/approved-3rd-party-actions/android-emulator-runner/main/README.md
- Isi: SDK install, AVD create, boot emulator KVM (Linux) /
  Hypervisor.Framework (macOS), `script:` custom, AVD snapshot caching,
  `emulator-options`, `disable-animations`. Rilis terbaru v2.38.0.
- Dipakai: workflow `.github/workflows/virtual-test.yml` repo ini.

### R2 — GitHub Actions billing (gratis repo publik)
- https://docs.github.com/en/billing/concepts/product-billing/github-actions
- Inti: standard runner gratis & tanpa batas di repo publik; privat
  $12/bulan (Free). Larger runner selalu berbayar — JANGAN dipakai.

### R3 — Solana Mobile CLI skill (resmi)
- https://docs.solanamobile.com/llms-full.txt (termasuk `create`,
  `templates`, `webshell`)
- Skill mirror: https://www.supercode.sh/en/skills/solana-mobile/solana-mobile-skills/solana-mobile
- Isi: `npx solana-mobile@latest create --template kotlin-compose-minimal`,
  manajemen emulator, install wallet APK untuk testing, validator lokal.

### R4 — adb screenrecord + screencap (Android Developers)
- https://developer.android.com/tools/adb#screenrecord
- https://developer.android.com/studio/run/emulator-record-screen
- Inti: `screenrecord [--size WxH] [--bit-rate R] [--time-limit T] path`
  — maks 180 dtk, tanpa audio, API 19+. Alternatif emulator:
  `adb emu screenrecord start` (WebM/GIF).
- Skill komunitas (referensi pola TestWatcher): 
  https://composables.com/skills/skydoves-capturing-screenshots-and-screenrecord
  (repo: skydoves/android-testing-skills, Apache-2.0, 347 stars).

### R5 — Pola screenshot/screenrecord saat test gagal (JUnit4 TestWatcher)
- Sumber sama dengan R4 (skydoves). Pola: TestWatcher + screencap +
  screenrecord di `onFailure`, artifact diunggah ke CI. Bahan untuk
  skill S2 bila diformalisasi.

### R6 — Seeker Connect Quickstart (Kotlin)
- https://docs.solanamobile.com/solana-mobile-stack/seeker-connect-quickstart
- Inti: `com.solanamobile:seeker-connect` + `seeker-connect-compose`
  (Maven Central), butuh compileSdk 36+, AGP 8.9.1+, Kotlin 2.0+.
  Template `kotlin-compose-minimal` sudah wired-up.
- Skill mirror: https://www.supercode.sh/en/skills/solana-mobile/solana-mobile-skills/seeker-connect

### R7 — Submit a New App (dApp Store, Solana Mobile Docs)
- https://docs.solanamobile.com/dapp-store/submit-new-app
- Inti: APK release bertanda tangan (tolak debug), arm64-v8a, maks 2 GB;
  aset: ikon 512×512 (tanpa transparansi), banner 1200×600, 4–8
  screenshot; website publik + ToS + privacy policy (HTTPS);
  Publisher Portal + KYC/KYB + publisher wallet (sedikit SOL);
  App NFT di-mint per aplikasi; review 3–4 hari kerja.
- ⚠️ KYC + wallet publisher = langkah pemilik (user), BUKAN agen.

### R8 — Runbook publikasi nyata (referensi lapangan, tiga.ws)
- https://www.armgit.com/armgit/three.ws/blob/main/docs/seeker-publishing.md
- Inti: alur Publisher Portal pasca-Mei 2026 (`dapp-store-cli` 1.0
  portal-backed), keystore JANGAN digandakan, API key portal disimpan
  di password manager pemilik, screenshot di Seeker fisik per
  perubahan listing. Status contoh: v1.0.0 live 2026-08-28.
- Dipakai sebagai referensi, BUKAN disalin: kode/teks kompetitor tidak
  disalin ke repo tim.

### R9 — Firebase Test Lab: kuota & harga
- https://firebase.google.com/docs/test-lab/usage-quotas-pricing
- Inti: Spark gratis 10 virtual + 5 fisik/hari; Blaze 60+30 menit
  gratis/hari lalu $1/$5 per jam. **Deprecated, tutup 30 Sep 2027.**

### R10 — Device farm gratis lain
- AWS Device Farm: https://aws.amazon.com/device-farm/pricing/ dan
  https://aws.amazon.com/device-farm/faqs — trial 1.000 menit sekali,
  lalu $0,17/menit.
- Revyl: https://revyl.com/compare/mobile-device-clouds-compared/ —
  free 1.200 menit/bulan tanpa kartu (belum terverifikasi tim).

## Usulan pembentukan tim/divisi tambahan (untuk keputusan parent/user)

1. **Tim 20 — Divisi Publikasi dApp Store** (diusulkan, belum dibentuk):
   pemilik langkah R7/R8 — aset listing (ikon/banner/screenshot),
   halaman ToS/privacy, koordinasi KYC + publisher wallet dengan user,
   submit rilis. Alasan: publikasi butuh identitas + wallet pemilik dan
   tidak boleh dicampur dengan QA; skill-nya berbeda (bukan testing).
   Keputusan dibutuhkan: bentuk atau gabung ke Tim 19?
2. **Perluasan Tim 19 (QA Android)**: tambah peran "operator Firebase
   Test Lab" bila cadangan #1 diaktifkan (butuh proyek Firebase via
   browser — lihat `docs/EVALUATION.md`).
3. **Tidak perlu tim baru untuk S1–S3**: sudah terbukti jalan di repo
   ini (workflow + rekaman); formalisasi skill-nya masuk antrean
   W-TERAP pasca-submit.

## Keputusan yang dibutuhkan (bukan di tangan subagent ini)

- Bentuk Tim 20 atau perluas Tim 19? (usulan di atas)
- Aktifkan Firebase Test Lab cadangan? (butuh langkah browser parent)
- Akun AWS untuk Device Farm? (butuh pendaftaran + kartu — minta
  keputusan spesifik user; JANGAN daftar diam-diam)
