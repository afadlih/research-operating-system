---
name: research-experiment
description: Pelaksanaan dan validasi eksperimen komputasional atau empiris untuk riset. Dipakai saat menjalankan eksperimen, membagi data train validation test, mencegah leakage, dan menjaga reproduksibilitas. Selalu dimuat bersama research-core.
license: MIT
compatibility: Claude Code, Gemini CLI, OpenAI Codex, Cursor, GitHub Copilot, ChatGPT / Gemini app (upload SKILL.md sebagai knowledge). Format Agent Skills terbuka, tidak butuh script atau akses jaringan.
---

# research-experiment

## Detail lengkap — buka kalau perlu

SKILL.md ini sudah cukup untuk tugas biasa. Buka file references di bawah
hanya kalau: aturan di atas kurang jelas, kamu butuh detail penuh modul itu,
atau sedang audit / verifikasi akhir. Jangan baca semuanya di awal.

- `references/05-research-experiment.md`

Kalau file references tidak ditemukan, berhenti dan beri tahu pengguna,
jangan menebak isinya.

## Kapan dimuat
Saat eksperimen komputasional atau empiris dijalankan atau ditinjau.

## Aturan
1. Jaga disiplin pembagian data train, validation, dan test. Jangan bocorkan data uji ke pelatihan atau tuning.
2. Bandingkan dengan baseline yang adil, dengan protokol yang sama.
3. Catat konfigurasi, seed, pengulangan, dan artefak. Simpan log dan output agar bisa direproduksi.
4. Lakukan ablation dan analisis sensitivitas saat relevan, dan laporkan hasilnya apa adanya.
5. Jangan pilih hasil terbaik secara selektif tanpa melaporkan variabilitasnya.
6. Kalau ada evaluasi manusia, muat juga skill research-human.

## Output yang diharapkan
Konfigurasi eksperimen, pembagian data, baseline, rencana tuning, log, artefak, dan hasil yang dieksekusi.
