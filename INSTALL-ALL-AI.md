# Install ROS Skills di semua AI — Claude, Gemini, GPT / Codex, Cursor, Copilot

Satu format, semua AI bisa pakai. Formatnya adalah Agent Skills yang terbuka: satu folder per skill, dengan `SKILL.md` di dalamnya.

Satu copy di `.agents/skills/` bisa dipakai oleh sebagian besar AI, kecuali Claude Code yang tidak membaca folder itu. Solusinya: satu copy asli di `.agents/skills/`, lalu symlink ke `.claude/skills/`.

## Cara tercepat

**Windows (PowerShell):**

```powershell
.\install.ps1
```

**Mac / Linux:**

```bash
bash install.sh
```

Script itu memasang ke semua folder AI di laptop kamu. Pilihan lain:
`--copy` (copy, bukan symlink), `--force` (timpa install lama — tanpa ini,
skill yang sudah ada di-skip), `--only claude,codex,gemini` (hanya ke AI
yang disebut), `--project` (hanya ke folder project saat ini:
`./.agents/skills/` dan `./.claude/skills/`).

Setelah install, restart AI kamu.

## Cara zip — tanpa install.sh

Benar, zip juga bisa, dan tidak perlu npm: skill ini tidak ada kode dan tidak ada dependency, jadi tidak ada yang perlu di-build atau di-install lewat npm.

1. Download `ros-skills-private-v1.2.2.zip`, lalu unzip.
2. Copy isi folder `skills/` (8 folder skill) ke folder skill AI yang kamu pakai, misalnya:
   - Claude Code: `~/.claude/skills/`
   - Codex / GPT, Gemini CLI, Cursor: `~/.agents/skills/`
   - Gemini CLI: `~/.gemini/skills/`
   - Cursor: `~/.cursor/skills/`
   - Copilot: `~/.copilot/skills/`
3. Restart AI kamu, lalu cek daftar skill.

Atau, setelah unzip, jalankan `bash install.sh` dari dalam folder hasil unzip — hasilnya sama, script itu hanya copy/symlink 8 folder tadi ke semua folder di atas.

## Cek install — GPT, Gemini, Claude

Paket ini privat, tidak dipublikasikan — tidak ada push. Setelah install,
cek 3 hal ini:

1. Jumlah skill = 8, semua nama muncul: research-core, research-writing, research-literature, research-methodology, research-experiment, research-analysis, research-human, research-audit. Catatan v1.2.0: `research-writing-naturalization` sudah tidak ada lagi — digabung ke `research-writing`. Kalau core, analysis, atau audit tidak muncul, scroll / cari namanya di kotak search dulu — di ChatGPT daftarnya bisa kepotong di layar.
2. Icon muncul: tiap skill tampil dengan icon warna + inisial sendiri, bukan placeholder rusak. Kalau masih placeholder, pastikan folder `agents/` dan `assets/` ikut ter-copy saat upload.
3. References kebaca: buka satu skill, pastikan file di `references/` ada dan bisa dibuka. Di ChatGPT, sebut nama skill secara eksplisit di chat, contoh: "Pakai skill research-core, baca references/00-RESEARCH-CORE.md lengkap, lalu kerjakan X." ChatGPT tidak auto-load references kalau tidak disuruh.
4. Jalankan `python3 validate.py` di folder paket — semua 8 harus lolos.

Catatan platform:
- Claude Code: baca SKILL.md dulu, lalu buka references saat dibutuhkan (progressive disclosure). Cek dengan `/` lalu lihat daftar skill.
- Gemini CLI: sama seperti Claude, via `~/.gemini/skills/` atau `~/.agents/skills/`. Cek dengan `/skills list`.
- ChatGPT / GPT: skill di-upload per folder. ChatGPT hanya menampilkan SKILL.md sebagai pintu masuk; references dibaca saat skill dipanggil dan AI disuruh membacanya. Karena itu tiap SKILL.md di v1.1.2 punya perintah eksplisit untuk membaca references. Kalau mau isi penuh selalu kebaca, buat Project ChatGPT dan upload file `research-protocol/` sebagai knowledge di Project itu.

## Cara manual per AI

### Claude Code

- Personal, semua project: `~/.claude/skills/<nama>/SKILL.md`
- Project saja: `.claude/skills/<nama>/SKILL.md`
- Cek: ketik `/` lalu lihat daftar skill, atau jalankan `/reload-skills` / mulai sesi baru.

### GPT / OpenAI Codex

- Personal: `~/.agents/skills/<nama>/SKILL.md`
- Project: `.agents/skills/<nama>/SKILL.md`
- Folder lama `~/.codex/skills/` masih dibaca, tapi folder baru yang disarankan adalah `~/.agents/skills/`.
- Cek: ketik `$` lalu nama skill, atau buka `/skills`.

### Gemini CLI

- Personal: `~/.gemini/skills/<nama>/SKILL.md` atau `~/.agents/skills/<nama>/SKILL.md`
- Project: `.gemini/skills/<nama>/SKILL.md` atau `.agents/skills/<nama>/SKILL.md`
- Install dari repo: `gemini skills install https://github.com/afadlih/research-operating-system --path skills/research-writing`
- Cek: jalankan `/skills list`, lalu `/skills reload` kalau perlu.

### Cursor

- Personal: `~/.cursor/skills/<nama>/SKILL.md` atau `~/.agents/skills/<nama>/SKILL.md`
- Project: `.cursor/skills/<nama>/SKILL.md` atau `.agents/skills/<nama>/SKILL.md`
- Cursor juga membaca `.claude/skills/` dan `.codex/skills/`.

### GitHub Copilot / VS Code

- Project: `.github/skills/<nama>/SKILL.md`, `.claude/skills/`, atau `.agents/skills/`
- Personal: `~/.copilot/skills/<nama>/SKILL.md`, `~/.claude/skills/`, atau `~/.agents/skills/`

### ChatGPT / Gemini app (bukan CLI)

Skill folder tidak bisa diinstall langsung seperti di atas. Cara yang bisa dipakai:

- ChatGPT: buat Project atau Custom GPT, upload file `SKILL.md` dan file referensi yang relevan sebagai knowledge, lalu tulis di instruksi: muat research-core dulu, lalu skill yang relevan.
- Gemini app: buat Gem, upload file yang sama sebagai knowledge.

Skill ini tidak butuh script atau akses jaringan, jadi bisa dipakai dengan cara upload file itu.

## Tabel ringkas

| AI | Personal | Project |
|---|---|---|
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Codex / GPT | `~/.agents/skills/` | `.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/` atau `~/.agents/skills/` | `.gemini/skills/` atau `.agents/skills/` |
| Cursor | `~/.cursor/skills/` atau `~/.agents/skills/` | `.cursor/skills/` atau `.agents/skills/` |
| Copilot | `~/.copilot/skills/` | `.github/skills/` atau `.agents/skills/` |

## Kenapa satu format bisa dipakai semua AI

Karena format Agent Skills adalah standar terbuka. Deskripsi di frontmatter adalah yang dibaca AI untuk memutuskan kapan skill dimuat. Karena itu deskripsi di semua skill ROS ditulis dengan kata yang umum dipakai pengguna, bukan dengan kata khusus satu platform: skripsi, thesis, paper, tinjauan pustaka, metode, hasil, pembahasan.

Frontmatter di paket ini hanya memakai field standar: `name`, `description`, `license`, dan `compatibility`. Tidak ada field khusus Claude yang akan diabaikan atau ditolak di platform lain.
