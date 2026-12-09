# QUICKSTART — ROS Skills, pemakaian pribadi

Paket ini privat, untuk kamu sendiri. Tidak dipublikasikan.
Atribusi di `ATTRIBUTION.md` tetap disimpan di dalam repo privat sebagai
catatan lisensi — tidak dipublikasikan ke mana-mana.

## Install — pilih satu

**Windows (PowerShell, kamu pakai Windows):**

```powershell
.\install.ps1
```

Itu copy (bukan symlink, karena symlink di Windows butuh admin).
Update: `.\install.ps1 -Force`

**Mac / Linux:**

```bash
bash install.sh
```

Update: `bash install.sh --force`

**Hanya ke satu AI saja:**

```bash
bash install.sh --only claude
bash install.sh --only codex,gemini
```

**Hanya ke project skripsi saja (tidak ke semua project):**

```bash
cd folder-skripsi-kamu
bash /path/ke/paket/install.sh --project
```

**Manual (semua OS, tanpa script):**
Unzip, lalu copy isi folder `skills/` (8 folder) ke:
- Claude Code: `~/.claude/skills/` (Windows: `%USERPROFILE%\.claude\skills\`)
- Codex / GPT, Gemini CLI, Cursor: `~/.agents/skills/`
- Gemini CLI: `~/.gemini/skills/` — atau cukup `~/.agents/skills/` saja
- Cursor: `~/.cursor/skills/`
- Copilot: `~/.copilot/skills/`

**ChatGPT / Gemini app (bukan CLI):**
Skill folder tidak bisa diinstall seperti di atas. Buat Project di ChatGPT
atau Gem di Gemini, upload `skills/research-core/SKILL.md` dan
`skills/research-writing/SKILL.md` sebagai knowledge, lalu tulis di
instruksi Project/Gem: "Muat research-core dulu, lalu skill yang relevan."

Lalu restart AI kamu.

## Cek install — 30 detik

- Claude Code: ketik `/` — harus muncul 8 skill `research-*`
- Codex: ketik `$` — harus muncul 8 skill
- Gemini CLI: `/skills list` — harus muncul 8 skill
- Kalau tidak muncul: restart AI, cek folder di atas benar-benar berisi
  8 folder, lalu jalankan `python3 validate.py` di folder paket.

## Pakai sehari-hari — 2 skill saja

Kamu tidak perlu hafal 8 skill. Untuk hampir semua tugas skripsi, cukup 2:

1. `research-core` — selalu dulu.
2. `research-writing` — untuk menulis / mengedit bab.

6 skill lain hanya kalau tugasnya memang itu: literature, methodology,
experiment, analysis, human, audit.

Contoh prompt (copy-paste, ganti X dengan tugasmu):

**Claude / Codex / Gemini CLI:**

```
Muat research-core dulu, lalu research-writing.
Edit Bab 2 skripsiku di bawah ini. Jangan tambah data atau sitasi baru.
Kalau ada klaim tanpa bukti, tandai, jangan diperkuat.

[ paste bab kamu ]
```

**Tinjauan pustaka:**

```
Muat research-core dulu, lalu research-literature.
Dari paper-paper ini, susun sintesis per tema, bukan daftar paper.
Tandai gap yang benar-benar belum terjawab.
```

**Audit akhir:**

```
Muat research-core dulu, lalu research-audit.
Audit naskah skripsiku sebelum diserahkan. Laporkan CRITICAL / MAJOR /
MINOR dengan format RULE | SEVERITY | LOCATION.
```

## Aturan yang tidak boleh dilanggar AI

- Bukti dulu, klaim kemudian. Jangan karang data, sitasi, statistik,
  atau kutipan.
- Kalau gaya bentrok dengan bukti, bukti menang.
- SKILL.md sudah cukup untuk tugas biasa. References hanya dibuka kalau
  aturan kurang jelas atau sedang audit — jangan baca semuanya di awal.
