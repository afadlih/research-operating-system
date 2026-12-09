---
name: research-analysis
description: Analisis dan interpretasi hasil riset untuk skripsi, thesis, dan paper. Dipakai saat menguji hipotesis, menghitung effect size, menafsirkan hasil, membuat batasan, atau menulis hasil dan pembahasan. Selalu dimuat bersama research-core.
license: MIT
compatibility: Claude Code, Gemini CLI, OpenAI Codex, Cursor, GitHub Copilot, ChatGPT / Gemini app (upload SKILL.md sebagai knowledge). Format Agent Skills terbuka, tidak butuh script atau akses jaringan.
---

# research-analysis

## Detail lengkap — buka kalau perlu

SKILL.md ini sudah cukup untuk tugas biasa. Buka file references di bawah
hanya kalau: aturan di atas kurang jelas, kamu butuh detail penuh modul itu,
atau sedang audit / verifikasi akhir. Jangan baca semuanya di awal.

- `references/06-research-analysis.md`

Kalau file references tidak ditemukan, berhenti dan beri tahu pengguna,
jangan menebak isinya.

## Kapan dimuat
Saat menafsirkan data atau hasil eksperimen: statistik deskriptif, pengujian hipotesis, effect size, interval kepercayaan, asumsi, perbandingan ganda, korelasi, regresi, metrik klasifikasi, kalibrasi, dan keterbatasan.

## Aturan
1. Periksa asumsi sebelum memilih uji. Laporkan saat asumsi dilanggar.
2. Laporkan effect size dan ketidakpastian, bukan hanya nilai p.
3. Jangan ubah interpretasi menjadi hasil tanpa label yang jelas.
4. Bedakan korelasi dengan kausalitas.
5. Laporkan error analysis dan keterbatasan secara jujur.
6. Tulis apa yang didukung hasil, dan apa yang tidak didukung hasil.

## Output yang diharapkan
Analisis deskriptif, analisis statistik, ketidakpastian, error analysis, interpretasi, dan daftar keterbatasan.
