# Blocker: file workflow tidak bisa masuk via API tim (2026-12-09)

## Fakta
- Repo ini (`calonrajaofficial/seeker-virtual-test`) SUDAH berisi template
  + smoke test + docs (commit `03761ad8`, 159 file).
- File `.github/workflows/virtual-test.yml` BELUM ada di repo.
- Penyebab: GitHub memblokir integrasi menulis file di bawah
  `.github/workflows/` tanpa izin `Workflows` eksplisit.
  - Kredensial API tim (`custom.github`, PAT): `POST /git/trees` dengan
    entri `.github/workflows/virtual-test.yml` -> **404 Not Found**;
    `PUT /contents/.github/workflows/_probe.yml` -> **404**. File lain
    (termasuk path `.github/virtual-test.yml` dan `workflows/x.yml`)
    berhasil — hanya `.github/workflows/` yang diblokir.
  - GitHub App Muse (`meta-muse-ai`, via MCP `create_or_update_file`):
    **403 "Resource not accessible by integration"** — App belum
    di-install di repo ini.
  - Aturan GitHub: file workflow butuh scope `workflow` (classic PAT),
    permission Workflows read+write (fine-grained PAT / GitHub App),
    atau dibuat lewat web UI oleh manusia yang login.

## Cara menyelesaikan (pilih satu, butuh browser/user)
### A. Web UI GitHub (disarankan, pasti berhasil, ~2 menit)
1. Buka https://github.com/calonrajaofficial/seeker-virtual-test
2. Add file -> Create new file.
3. Path: `.github/workflows/virtual-test.yml`
4. Isi: salin dari `workflow-virtual-test.yml` (di folder lab lokal
   `~/workspace/makefun/seeker-virtual-test/`, atau dari commit lokal).
5. Commit directly to `main`. Push ini OTOMATIS memicu workflow
   "Virtual Android Test (Tim 19 QA Lab)" — run pertama membuktikan
   jalur virtual end-to-end.
6. Setelah run selesai: Actions -> run -> Artifacts ->
   `virtual-test-recording` (berisi `recordings/smoke-test.mp4`).

### B. Install GitHub App Muse di repo ini, lalu ulangi via MCP
1. Buka https://github.com/apps/meta-muse-ai/installations/new
2. Pilih repo `seeker-virtual-test`.
3. Minta agen mengulang `create_or_update_file` untuk workflow.
4. TIDAK PASTI: App juga harus punya permission Workflows — bila
   masih 403, kembali ke cara A.

## Setelah workflow masuk
- Jalankan `python3 ~/workspace/makefun/seeker-virtual-test/poll-run.py`
  dari VM untuk menunggu run selesai + mengunduh artifact ke
  `~/workspace/makefun/seeker-virtual-test/recordings/`.
