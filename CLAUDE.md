# AGENTS.md — Research Operating System

Untuk semua AI agent yang membaca file ini: Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, dan agent lain yang mengikuti format Agent Skills.

## Aturan utama

Muat skill `research-core` dulu untuk semua tugas riset. Lalu muat skill yang paling kecil dan relevan.

SKILL.md sudah cukup untuk tugas biasa. Buka file di folder `references/`-nya hanya kalau aturan di SKILL.md kurang jelas, butuh detail penuh modul itu, atau sedang audit / verifikasi akhir. Jangan baca semua references di awal.

Urutan prioritas: accuracy > source fidelity > logical coherence > consistency > clarity > author voice > stylistic polish.

Jangan mengarang data, sitasi, statistik, atau kutipan. Kalau bukti tidak ada, tulis bahwa bukti belum ada.

## Skills yang tersedia

- `research-core` — tata kelola riset, bukti dulu klaim kemudian.
- `research-writing` — menulis dan menyunting tulisan akademik Bahasa Indonesia berbasis bukti, termasuk naturalisasi (dulu skill terpisah `research-writing-naturalization`, digabung di v1.2.0) dan kalibrasi klaim-bukti.
- `research-literature` — tinjauan pustaka dan penilaian sumber.
- `research-methodology` — desain metodologi.
- `research-experiment` — pelaksanaan eksperimen dan reproduksibilitas.
- `research-analysis` — analisis dan interpretasi hasil.
- `research-human` — riset yang melibatkan manusia.
- `research-audit` — audit akhir sebelum diserahkan.

## Cara memuat skill

Setiap skill adalah folder di `skills/<nama>/SKILL.md` dengan frontmatter `name` dan `description`. Baca deskripsinya untuk memutuskan kapan memuatnya. Jangan muat semua skill sekaligus.

## Catatan platform

File ini dibaca oleh Codex, Cursor, dan Copilot. Claude Code membaca `CLAUDE.md` dan Gemini CLI membaca `GEMINI.md` — keduanya berisi salinan aturan di file ini, bukan impor `@AGENTS.md`, supaya tetap bekerja walau AI itu tidak mendukung impor file.
