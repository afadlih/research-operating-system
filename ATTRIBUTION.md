# Atribusi — wajib dipertahankan

Paket ini menggabungkan gagasan dari tiga repo publik, semuanya ditulis
ulang dengan kata-kata sendiri mengikuti prinsip ROS. Tidak ada salinan
verbatim dari ketiganya di paket ini. Atribusi di bawah ini wajib ada di
repo — menghapusnya bukan penyederhanaan, melainkan pelanggaran lisensi
dan plagiarisme.

## 1. blader/humanizer — MIT License

- Sumber: https://github.com/blader/humanizer
- Lisensi: MIT, Copyright (c) 2025 Siqi Chen.
- Yang dipakai: ringkasan 5 pola terkuat (kontras dibuat-buat, penutup satu
  baris, pepatah yang terdengar dalam, pemanasan sebelum poin, berdebat
  dengan siapa-siapa) di `skills/research-writing/SKILL.md`, ditulis ulang
  dengan kata-kata sendiri.
- Yang TIDAK dipakai: 26 pola lengkap dan 504 baris SKILL.md-nya — tidak
  disalin.
- Batas yang diikuti: Humanizer sendiri menyatakan ia "edits for human
  readers. It does not try to get past AI detectors, and detectors still
  flag most of its output." Paket ini mengikuti batas yang sama.
- Kewajiban MIT: "The above copyright notice and this permission notice
  shall be included in all copies or substantial portions of the Software."
  Karena itu nama, link, dan pemberitahuan hak cipta ini harus tetap ada
  di setiap salinan atau bagian substansial. Menghapusnya melanggar MIT.

## 2. mchardyan/anti-ai-writer — tanpa LICENSE

- Sumber: https://github.com/mchardyan/anti-ai-writer — v2.0.0, Paraphrasing
  Skill for Claude to Reduce AI Detector Result, fokus tulisan akademik
  Bahasa Indonesia.
- Lisensi: tidak ada file LICENSE di root saat dicek 17–18 Nov 2026 dan
  9 Des 2026 (GitHub API: license None). Repo hanya berisi README.md,
  SKILL.md, dan blacklisted-words.md. README-nya merujuk
  `references/banned-words.md` yang tidak ada (404); daftar kata yang
  sebenarnya ada di `blacklisted-words.md` di root.
- Yang dipakai: adaptasi prinsip dan struktur modul 12 (N-01 s.d. N-12 di
  v1.1.1, diringkas jadi 6 aturan di v1.2.0), ditulis ulang dengan
  kata-kata sendiri. Daftar kata lengkapnya TIDAK disalin verbatim —
  hanya dirangkum per kategori di `references/words-to-avoid-id.md` dan
  `skills/research-writing/references/anti-ai-writer-detail.md`, dengan rujukan ke repo asal.
- Catatan pemilik: repo ini sendiri menyatakan skill-nya "ditujukan untuk
  meningkatkan kualitas dan kealamian tulisan, bukan untuk menjamin bahwa
  sebuah teks akan lolos dari AI detector tertentu."
- Kalau di kemudian hari ditemukan file LICENSE yang membatasi penggunaan,
  perbarui catatan ini dan sesuaikan penggunaannya.

## 3. xinyunluuu/anti-ai-writing — tanpa LICENSE

- Sumber: https://github.com/xinyunluuu/anti-ai-writing — Anti-AI writing
  skill for Codex, dibuat 7 Des 2026, 0 stars saat dicek 9 Des 2026.
  Struktur: `skills/anti-ai-writing/`, `README.md`, `README.en.md`.
- Lisensi: tidak ada file LICENSE di root saat dicek 9 Des 2026.
- Yang dipakai: hanya prinsip kalibrasi klaim-bukti (3 cek di
  `skills/research-writing/SKILL.md`), diringkas dengan kata-kata sendiri
  dari contohnya: hapus penilaian yang tidak diukur, angka dulu baru
  penilaian, cocokkan kesimpulan dengan batas pengukuran. Tidak ada teks,
  contoh, atau file repo ini yang disalin verbatim.
- Repo ini sendiri merujuk Humanizer, GitLab, dan SoSy-Lab sebagai
  referensinya — prinsip yang diambil di sini adalah yang selaras dengan
  ROS (bukti dulu, klaim kemudian), bukan teknik baru.

## 4. Research Operating System — repo pemilik

- Sumber: https://github.com/afadlih/research-operating-system
- Semua modul ROS (core, literature, methodology, experiment, analysis,
  human, audit, writing) adalah karya pemilik repo. Ketiga referensi di
  atas tunduk ke `research-core`: kalau gaya bentrok dengan bukti, bukti
  menang.
