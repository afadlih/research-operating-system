# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/), and this project adheres to [Semantic Versioning](https://semver.org/).

## [1.2.2] - 2026-12-09 — deep review dengan skill-creator (Anthropic) + agentskills.io

Deep review kedua, memakai skill yang sudah terinstall: `anthropics-skills/skill-creator` (standar resmi membuat skill), spesifikasi Agent Skills (agentskills.io), dan `doc-coauthoring` (alur tulis bersama + reader testing).

- **Daftar isi untuk references besar.** Aturan skill-creator: file references di atas 300 baris harus punya daftar isi. 8 file (903–1.244 baris) selama ini tidak punya. Sekarang semua punya "Daftar isi" dari judul bagian (aturan R-01, M-01, dst tidak dimasukkan supaya daftarnya tetap ringkas: 24–50 entri per file, bukan 125).
- **Contoh input/output di research-writing.** Spesifikasi Agent Skills merekomendasikan contoh di badan SKILL.md. Selama ini hanya research-core yang punya contoh; 7 skill lain tidak ada. Ditambah 2 contoh singkat (kalimat generik tanpa bukti, klaim yang tidak diukur) + bagian "Kasus khusus" (draf sudah bagus, teks tanpa sitasi, istilah teknis di daftar periksa, permintaan "buat lolos detector").
- **Evals seperti skill-creator.** Baru: `evals/evals.json` (3 prompt uji) + `evals/iteration-1.md`. Eval 3 baru (paragraf metodologi) dijalankan dengan skill vs tanpa skill: with-skill menghapus "sangat efektif", "secara signifikan", dan pepatah "Pada intinya"; baseline hanya memoles dan mempertahankan 4 pola. Kesimpulan: skill mengubah hasil secara nyata pada teks berpola AI, dan menahan diri pada teks yang sudah bagus.
- **CLAUDE.md / GEMINI.md tidak lagi cuma `@AGENTS.md`.** Isi `@AGENTS.md` belum terbukti didukung semua AI (terutama Gemini CLI). Kedua file sekarang berisi salinan lengkap aturan AGENTS.md (32 baris), jadi tetap bekerja tanpa impor file.
- **File LICENSE ditambahkan** di root paket (MIT, Copyright © 2026 Ahmad Fadlih Wahyu Sardana, untuk bagian asli ROS). Selama ini frontmatter mengklaim MIT tapi tidak ada file lisensinya; bagian adaptasi tetap mengikuti ATTRIBUTION.md.
- **Duplikat yatim dihapus.** `references/anti-ai-writer-detail.md` di root paket adalah salinan identik dari file di `skills/research-writing/references/` dan tidak dirujuk skill mana pun — dihapus, beserta folder `references/` yang kosong. (Duplikat `research-protocol/` vs `skills/*/references/` sengaja dipertahankan: protocol adalah sumber, references adalah salinan per skill.)
- **Versi diselaraskan.** Judul `research-writing` masih tertulis v1.2.0 di paket v1.2.1 — diperbaiki ke v1.2.2. File `module-12-v1.1.1.md` diganti nama jadi `module-12.md` (2 rujukan di SKILL.md diperbarui).
- **`validate.py` diperketat lagi:** sekarang cek juga file LICENSE ada, dan setiap references di atas 300 baris punya "## Daftar isi".

## [1.2.1] - 2026-12-09 — edisi privat, deep review

- Saat itu masih privat, untuk pemakaian pribadi, belum dipublikasikan. `ATTRIBUTION.md` tetap disimpan sebagai catatan lisensi.
- Deep review: references tidak lagi "WAJIB dibaca lengkap" di awal — SKILL.md sudah cukup untuk tugas biasa (total references 9.773 baris, terlalu berat dibaca tiap tugas). References dibuka hanya kalau aturan kurang jelas atau sedang audit. `AGENTS.md` diselaraskan dengan aturan ini.
- Presisi deskripsi: `research-writing` 577 → 291 karakter, `research-audit` / `research-experiment` / `research-human` dipangkas ke ~234 karakter. Semua deskripsi sekarang di bawah 400 karakter (kecuali yang memang sudah pendek) supaya AI lebih tepat memutuskan kapan memuat skill.
- `research-writing` self-check 12 poin → 5 cek wajib + 4 cek lanjutan. Yang wajib selalu jalan, yang lanjutan hanya sebelum diserahkan.
- Install semua AI: `install.sh` tambah `~/.codex/skills`, `--only claude,codex,gemini,...`, dan `--project` (install ke folder project saja). Baru: `install.ps1` untuk Windows (copy, bukan symlink — symlink butuh admin). Baru: `QUICKSTART.md` dengan contoh prompt copy-paste untuk Claude / GPT / Gemini.
- `compatibility` di semua skill tambah ChatGPT / Gemini app (upload SKILL.md sebagai knowledge).
- `validate.py` diperketat: sekarang cek juga references yang dirujuk benar-benar ada, `agents/openai.yaml` + `display_name`, `assets/icon.svg` tidak kosong, tidak ada path `../`, dan jumlah skill harus 8. Icon dicek: 8 icon SVG 412 byte, warna + inisial berbeda per skill, `brand_color` cocok dengan isi icon.

## [1.2.0] - 2026-12-09 — penyederhanaan, bukan penambahan teknik

- Gabung `research-writing` + `research-writing-naturalization` jadi satu skill `research-writing`. 9 skill jadi 8. Referensi modul 12 pindah ke `skills/research-writing/references/` (module-12-v1.1.1.md, anti-ai-writer-detail.md, words-to-avoid-id.md). Tidak ada path `../` antar skill.
- Naturalisasi diringkas dari N-01 s.d. N-12 jadi 6 aturan di dalam `research-writing`. Tidak ada teknik naturalisasi baru, tidak ada penambahan daftar kata verbatim.
- Tambah 2 ringkasan baru di `research-writing`, ditulis ulang dengan kata-kata sendiri dan tunduk ke research-core: 5 pola paling kentara dari blader/humanizer (MIT) dan 3 cek kalibrasi klaim-bukti dari xinyunluuu/anti-ai-writing. Lihat `ATTRIBUTION.md`.
- Tambah `README.md` satu halaman (install 3 langkah) dan `ATTRIBUTION.md` (wajib dipertahankan — MIT Humanizer mewajibkan pemberitahuan hak cipta; dua repo lain tanpa LICENSE, jadi hanya adaptasi, bukan salinan verbatim).
- `install.sh`: tambah `--force` untuk menimpa install lama (dulu skill yang sudah ada di-skip diam-diam, jadi update tidak jalan). `INSTALL-ALL-AI.md` diperbarui: 9 jadi 8 skill.
- Batas yang dipertahankan: skill ini bukan trik lolos detector. Humanizer dan anti-ai-writer sendiri menyatakan hal yang sama di README masing-masing.

## [1.1.3] - 2026-11-18

- Tambah icon per skill untuk ChatGPT / Codex: `agents/openai.yaml` + `assets/icon.svg` + `assets/icon.png` di tiap skill, dengan display_name, short_description, brand_color, dan default_prompt. Tanpa file ini ChatGPT menampilkan placeholder gambar rusak.
- Uji per skill v1.1.2: semua 9 references sesuai topik skill-nya (core tata kelola, writing akademik, literature pencarian sumber, methodology desain, experiment eksekusi, analysis statistik, human partisipan, audit PASS/FAIL, naturalization modul 12). Audit adalah yang paling tipis di sumber aslinya (198 baris, modul lain 1.000+ baris) — itu batas dari repo ROS, bukan kesalahan paket.

### Catatan push

- Di repo ini icon_large di `agents/openai.yaml` menunjuk ke `assets/icon.svg`, bukan `icon.png`, karena push via GitHub snapshot hanya membawa file UTF-8 (PNG biner tidak ikut). Zip install tetap berisi `icon.png`.
- `skills/research-core/references/RESEARCH.md` memakai router terbaru (903 baris, sudah memuat modul 12), bukan versi lama 869 baris.

## [1.1.2] - 2026-11-18

Perbaikan references wajib, sebelum push. Bukan penambahan isi anti-ai-writer.

- Tiap skill sekarang punya file modul ROS lengkap di `references/`-nya sendiri: core 937+869 baris, writing 1.172 baris, literature 1.022, methodology 1.244, experiment 1.213, analysis 1.237, human 1.074, audit 198, naturalization modul 12 + detail + words-to-avoid.
- Perbaiki path rusak di research-writing-naturalization: `../research-writing/references/words-to-avoid-id.md` diganti jadi `references/words-to-avoid-id.md` di dalam skill itu sendiri, dan file-nya dicopy ke sana. Tidak ada lagi path `../` antar skill di seluruh paket.
- Tiap SKILL.md ditambah bagian "Isi lengkap — wajib dibaca" yang memerintahkan AI membaca references lengkap, bukan hanya SKILL.md.
- AGENTS.md dan INSTALL-ALL-AI.md ditambah aturan dan checklist verifikasi install ke GPT, Gemini, dan Claude (jumlah 9 skill, references kebaca, validate.py lolos).

## [1.1.1] - 2026-11-18

### Added

- **Naturalization Module** (`research-protocol/12-research-writing-naturalization.md`) - Indonesian academic prose naturalization, adapted from anti-ai-writer v2.0.0 by mchardyan (https://github.com/mchardyan/anti-ai-writer), rewritten in ROS terms and governed by the Core. Covers sentence-length variation, rule-of-three avoidance, parataxis reduction, generic-opening reduction, active-voice preference, hedging control, punctuation discipline, and specificity with verified details.
- **Installable Agent Skills** (`skills/`) - 9 skills in the open Agent Skills format, usable in Claude Code, Gemini CLI, OpenAI Codex, Cursor, and GitHub Copilot: research-core, research-writing, research-writing-naturalization, research-literature, research-methodology, research-experiment, research-analysis, research-human, research-audit.
- **Multi-AI install** (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `INSTALL-ALL-AI.md`, `install.sh`) - one skills copy serves all supported agents; install script copies or symlinks to `~/.claude/skills/`, `~/.agents/skills/`, `~/.gemini/skills/`, `~/.cursor/skills/`, and `~/.copilot/skills/`.
- **Anti-ai-writer detail reference** (`references/anti-ai-writer-detail.md`) - detailed summary of the source skill's structure, rules, and word-list categories, with attribution and a license note. The source list is not copied verbatim.

### Changed

- **Router** (`research-protocol/RESEARCH.md`) - added module 12 to Available Modules, Minimal Loading Rule, Task Routing Table, Lifecycle Phase 5, and Unified Audit Format with prefix `N-XX`.
- **Writing Module** (`research-protocol/01-research-writing.md`) - added a Naturalization section pointing to module 12, and clarified that module 12 is subordinate to the Core and to module 01.

### Notes

- Source repo anti-ai-writer showed no LICENSE file at the root when checked 17-18 Nov 2026 (GitHub API: license None). Fadlih stated 18 Nov 2026 that the license is open and may be taken and adapted to ROS. This package follows that statement, with attribution, and its contents are paraphrased in ROS terms, not copied verbatim. See `LICENSE-NOTE.md`.
- This module does not guarantee any AI detector score. Its purpose is writing quality and naturalness under evidence discipline.

## [1.0.0] - 2026-09-20

### Added

- **Core Protocol** (`00-RESEARCH-CORE.md`) - universal research integrity rules, evidence discipline, and verification gates.
- **Writing Module** (`01-research-writing.md`) - academic writing standards, paraphrasing rules, and citation integrity.
- **Human Subjects Module** (`02-research-human.md`) - participant handling, consent, privacy, and human evaluation protocols.
- **Literature Module** (`03-research-literature.md`) - source evaluation, evidence hierarchy, synthesis, and gap construction.
- **Methodology Module** (`04-research-methodology.md`) - research design, variables, sampling, validity, and methodological justification.
- **Experiment Module** (`05-research-experiment.md`) - experiment execution, leakage prevention, baseline fairness, and reproducibility.
- **Analysis Module** (`06-research-analysis.md`) - statistical testing, effect size, uncertainty, and conclusion discipline.
- **Audit Module** (`07-research-audit.md`) - cross-module alignment audit and final research readiness assessment.
- **Decision Log Template** (`08-research-decision-log.md`) - structured decision tracking and rationale preservation.
- **Project Context Template** (`09-project-context-template.md`) - project-specific research context record.
- **Domain Adaptation** (`10-research-domain-adaptation.md`) - multi-domain support (CS, Education, Psychology, Health, Business, Economics, Social Science, Law, Humanities).
- **Background Generator** (`11-research-background-generator.md`) - research background construction and gap development guide.
- **Router** (`RESEARCH.md`) - main orchestration file with task routing table and research lifecycle phases.
- **Agent Config** (`AGENTS.md`) - AI agent integration rules for coding agents and IDE assistants.
- **Prompt Library** - ready-to-use prompts for starting research, literature review, and reviewer mode.
- **User Guides** - English and Bahasa Indonesia user guides.
- **Platform Maps** - setup instructions for ChatGPT, Gemini, Claude, NotebookLM, and coding agents.
- **Workflow Diagram** - visual overview of the research operating system workflow.
