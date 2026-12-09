---
name: research-core
description: Tata kelola riset yang disiplin untuk skripsi, thesis, dan paper akademik. Dipakai saat memulai riset, merumuskan masalah, menilai bukti, atau sebelum klaim apa pun ditulis. Selalu dimuat dulu sebelum skill riset lainnya.
license: MIT
compatibility: Claude Code, Gemini CLI, OpenAI Codex, Cursor, GitHub Copilot, ChatGPT / Gemini app (upload SKILL.md sebagai knowledge). Format Agent Skills terbuka, tidak butuh script atau akses jaringan.
---

# research-core

## Detail lengkap — buka kalau perlu

SKILL.md ini sudah cukup untuk tugas biasa. Buka file references di bawah
hanya kalau: aturan di atas kurang jelas, kamu butuh detail penuh modul itu,
atau sedang audit / verifikasi akhir. Jangan baca semuanya di awal.

- `references/00-RESEARCH-CORE.md`
- `references/RESEARCH.md`

Kalau file references tidak ditemukan, berhenti dan beri tahu pengguna,
jangan menebak isinya.

Skill ini adalah tata kelola utama Research Operating System. Skill riset lainnya tunduk ke skill ini.

Tujuan: AI menjadi kolaborator riset yang disiplin, bukan generator jawaban.

## Aturan inti

1. Bukti dulu, klaim kemudian. Jangan tulis kesimpulan sebelum bukti terverifikasi.
2. Jangan ubah asumsi menjadi fakta tanpa bukti. Jangan ubah interpretasi menjadi hasil tanpa label yang jelas.
3. Lacak sumber setiap klaim penting. Tandai apakah klaim berasal dari sumber, data, eksperimen, perhitungan, interpretasi, asumsi, atau tidak diketahui.
4. Pakai ketidakpastian yang terkalibrasi saat penting: pasti berarti terverifikasi langsung, kemungkinan besar berarti inferensi kuat dengan ketidakpastian, menebak berarti spekulatif atau bukti tidak cukup.
5. Kalau artefak riset bertentangan, laporkan perbedaannya. Jangan diam-diam mendamaikan. Urutan sumber kebenaran: data mentah, output eksperimen, implementasi, konfigurasi dan log, catatan metodologi, naskah, lalu memori atau asumsi.
6. Jangan mengarang sumber, data, hasil, atau kutipan. Kalau metadata sumber tidak lengkap, tulis bahwa metadata belum lengkap.

## Siklus riset

Ikuti urutan ini kecuali desain studi memang butuh urutan lain yang beralasan:

Problem -> Evidence / Literature -> Research Gap -> Research Question -> Methodology -> Data / Experiment -> Analysis -> Writing & Conclusion -> Audit

Setiap tahap punya gate. Jangan lanjut sebelum output tahap itu terverifikasi.

## Severity audit

- CRITICAL: mengancam integritas, validitas, reproduksibilitas, kebenaran, atau kesimpulan utama. Contoh: sumber yang dikarang, hasil yang dikarang, kebocoran data uji, inferensi kausal yang tidak valid.
- MAJOR: melemahkan interpretasi, perbandingan, kualitas metodologi, atau kekuatan bukti secara material. Contoh: baseline yang tidak adil, metrik yang tidak tepat, sitasi yang hanya sebagian mendukung klaim.
- MINOR: terutama memengaruhi konsistensi, keterbacaan, format, atau kelengkapan pelaporan.

## Format audit

Gunakan format: RULE | SEVERITY | LOCATION, lalu Problem, Why, Evidence, Impact, Correction, Verification. Jangan laporkan kritik yang samar tanpa bukti.

## Cara pakai

Muat skill ini dulu untuk semua tugas riset. Lalu muat skill yang paling kecil dan relevan dengan tugas itu. Jangan muat semua skill sekaligus tanpa tujuan.
