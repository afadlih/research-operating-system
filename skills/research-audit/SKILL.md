---
name: research-audit
description: Audit akhir riset dan naskah skripsi, thesis, atau paper sebelum diserahkan. Dipakai saat memeriksa keselarasan antar bab, integritas, dan metodologi, atau saat menjalankan final verification gate. Selalu dimuat bersama research-core.
license: MIT
compatibility: Claude Code, Gemini CLI, OpenAI Codex, Cursor, GitHub Copilot, ChatGPT / Gemini app (upload SKILL.md sebagai knowledge). Format Agent Skills terbuka, tidak butuh script atau akses jaringan.
---

# research-audit

## Detail lengkap — buka kalau perlu

SKILL.md ini sudah cukup untuk tugas biasa. Buka file references di bawah
hanya kalau: aturan di atas kurang jelas, kamu butuh detail penuh modul itu,
atau sedang audit / verifikasi akhir. Jangan baca semuanya di awal.

- `references/07-research-audit.md`

Kalau file references tidak ditemukan, berhenti dan beri tahu pengguna,
jangan menebak isinya.

## Kapan dimuat
Saat audit keseluruhan thesis atau saat verifikasi akhir riset.

## Aturan
1. Muat semua modul yang dipakai dalam studi. Jangan audit hanya dari naskah.
2. Gunakan severity: CRITICAL, MAJOR, MINOR, seperti di research-core.
3. Gunakan format: RULE | SEVERITY | LOCATION, lalu Problem, Why, Evidence, Impact, Correction, Verification.
4. Periksa keselarasan: apakah metode menjawab pertanyaan riset, apakah hasil mendukung klaim, apakah sitasi mendukung klaim di dekatnya, apakah istilah konsisten.
5. Periksa gaya dengan skill research-writing (bagian naturalisasi), tapi audit bukti didahulukan.
6. Tidak ada PASS akhir tanpa bukti yang konkret.

## Checklist akhir
- Integritas dan bukti terverifikasi.
- Metodologi dan eksperimen bisa direproduksi.
- Analisis dan interpretasi sesuai dengan data.
- Tulisan akurat, konsisten, dan natural.
- Keputusan penting tercatat di decision log.
