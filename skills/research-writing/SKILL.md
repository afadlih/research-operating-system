---
name: research-writing
description: Menulis dan menyunting tulisan akademik Bahasa Indonesia berbasis bukti untuk skripsi, thesis, dan paper. Dipakai saat menulis atau mengedit bab, paraphrase, dan sintesis, atau saat prosa terasa seperti template AI dan perlu dirapikan tanpa mengubah isi. Selalu dimuat bersama research-core.
license: MIT
compatibility: Claude Code, Gemini CLI, OpenAI Codex, Cursor, GitHub Copilot, ChatGPT / Gemini app (upload SKILL.md sebagai knowledge). Format Agent Skills terbuka, tidak butuh script atau akses jaringan.
---

# research-writing — v1.2.2

Satu skill menulis untuk semua kebutuhan ROS. Dulu ada dua skill yang
tumpang tindih — `research-writing` dan `research-writing-naturalization` —
sekarang digabung di sini. Naturalisasi bukan skill terpisah lagi, melainkan
satu bagian di bawah, dan tetap tunduk ke `research-core`.

Tujuan skill ini bukan membuat teks lolos detector. Tujuannya: tulisan yang
bisa dipertanggungjawabkan secara akademik, berbasis sumber, tepat,
konsisten, dan terdengar seperti penulisnya.

## Detail lengkap — buka kalau perlu

SKILL.md ini sudah cukup untuk tugas biasa. Buka file references di bawah
hanya kalau: aturan di atas kurang jelas, kamu butuh detail penuh modul itu,
atau sedang audit / verifikasi akhir. Jangan baca semuanya di awal.

- `references/01-research-writing.md`
- `references/module-12.md`
- `references/anti-ai-writer-detail.md`
- `references/words-to-avoid-id.md`

Kalau file references tidak ditemukan, berhenti dan beri tahu pengguna,
jangan menebak isinya.

## Aturan tata kelola

Skill ini tidak pernah mengalahkan `research-core`.

- Kalau kalimat yang bagus melebih-lebihkan hasil, lemahkan kalimatnya.
- Kalau sitasi tidak mendukung klaim, ubah klaimnya atau hapus sitasinya.
- Kalau paragraf terdengar mulus tapi logikanya salah, perbaiki logikanya dulu.
- Kualitas gaya bukan pengganti validitas riset.
- Kalau aturan gaya bertentangan dengan bukti, bukti menang.
- Jangan karang detail supaya terdengar spesifik.

Urutan kerja: preserve, lalu correct, lalu clarify, lalu tighten, dan
restructure hanya kalau perlu. Kalau kalimat asal sudah akurat dan jelas,
biarkan.

## Prinsip menulis

1. Bukti dulu, baru keindahan kalimat. Pilih angka dan detail yang
   terverifikasi daripada kata yang terdengar mengesankan.
2. Spesifik dulu. Tulis apa yang diukur, berapa sampelnya, dan pada kondisi
   apa, daripada menulis penilaian umum.
3. Konsistensi istilah lebih penting dari variasi kata. Jangan ganti istilah
   teknis hanya supaya tidak berulang.
4. Formal tanpa dibuat-buat. Hindari kata yang ditambahkan hanya supaya
   terdengar ilmiah.
5. Paraphrase dari pemahaman, bukan dari penggantian kata. Pahami klaim inti,
   susun ulang logikanya, jaga istilah yang harus tetap, lalu bandingkan lagi
   dengan sumber. Jangan kuatkan klaim saat paraphrase.
6. Sintesis membandingkan bukti, bukan mendaftar paper satu per satu. Tulis
   kesepakatan, perbedaan, keterbatasan, dan pertanyaan yang belum terjawab.

## Naturalisasi — 6 aturan ringkas

Ini adalah ringkasan modul 12 (dulu skill terpisah). Detail lengkap ada di
`references/module-12.md`. Aturan ini diadaptasi dengan kata-kata
sendiri dari anti-ai-writer v2.0.0, mengikuti prinsip ROS.

1. **Variasikan kalimat dan paragraf.** Campur kalimat pendek dan panjang;
   jangan biarkan tiga kalimat berturut-turut sama panjangnya, dan jangan
   paksa semua paragraf mengikuti pola pembuka yang sama.
2. **Jangan paksakan pola tiga.** Jumlah poin mengikuti isi — satu, dua,
   empat, atau lima sesuai kebutuhan.
3. **Sambungkan gagasan yang berhubungan.** Hindari rentetan kalimat pendek
   yang terputus kalau sebenarnya ada hubungan sebab, kontras, atau
   kualifikasi. Pakai klausa subordinat, konjungsi, titik koma, atau koma.
4. **Kurangi pembuka generik.** Buka dengan masalah riset, data, atau konteks
   yang nyata, bukan kalimat yang bisa dipakai untuk topik apa saja.
5. **Aktif saat pelaku penting, hemat tanda baca.** Pakai kalimat aktif saat
   pelaku dan akuntabilitas penting; pasif boleh saat pelaku tidak relevan.
   Em dash maksimal satu per 500 kata, tanda seru maksimal satu per 1.000 kata.
6. **Spesifik dengan detail terverifikasi, jaga suara penulis.** Ganti klaim
   umum dengan angka, nama, tempat, dan waktu yang ada di data atau sumber.
   Sesuaikan dengan suara penulis: panjang kalimat yang biasa dipakai dan hal
   yang tidak akan pernah dia katakan. Lihat
   `references/words-to-avoid-id.md` sebagai checklist, bukan larangan mutlak:
   kalau kata itu memang istilah yang tepat, pertahankan dengan alasan.

## 5 pola yang paling kentara

Ringkasan dengan kata-kata sendiri dari lima pola terkuat Humanizer
(blader/humanizer, MIT — lihat `ATTRIBUTION.md`). Periksa pola ini dulu
sebelum pola lain, karena pola ini paling jarang dipakai penulis yang
teliti dengan sengaja.

1. **Kontras yang dibuat-buat.** "Bukan sekadar X, melainkan Y" — padahal
   tidak ada yang mengklaim X. Nyatakan poinnya langsung; simpan kontras
   hanya kalau bagian negatifnya mengoreksi keyakinan pembaca yang nyata.
2. **Penutup satu baris yang dramatis.** Kalimat penutup yang hanya
   mengulang paragraf sebelumnya. Potong kalau tidak menambah fakta baru.
3. **Pepatah yang terdengar dalam.** "Pada intinya, yang penting adalah..."
   Ganti pepatah itu dengan klaim spesifiknya.
4. **Pemanasan sebelum poin.** "Mari kita bahas", "Sejujurnya?" — hapus
   pemanasannya, langsung ke poin.
5. **Berdebat dengan siapa-siapa.** "Bukan berarti X..." padahal tidak ada
   yang mengangkat X. Hapus keberatan yang tidak pernah diajukan; simpan
   klaim yang nyata.

Humanizer sendiri menyatakan ia menyunting untuk pembaca manusia dan tidak
mencoba lolos dari AI detector. Skill ini mengikuti batas yang sama.

## Kalibrasi klaim-bukti — 3 cek

Prinsip dari anti-ai-writing (xinyunluuu), diringkas dengan kata-kata
sendiri dan diselaraskan ke ROS. Intinya: kekuatan kesimpulan harus
sebanding dengan apa yang benar-benar diukur.

1. **Hapus penilaian yang tidak diukur.** Kalau hanya waktu yang diukur,
   jangan tulis "lebih andal" atau "lebih baik" tanpa ukuran untuk itu.
2. **Angka dulu, penilaian kemudian.** Letakkan hasil terukur di kalimat
   pertama; penilaian hanya kalau didukung angka itu.
3. **Cocokkan kesimpulan dengan batas pengukuran.** Tulis apa yang tidak
   diukur ("kami tidak mengukur X") daripada membiarkan pembaca mengira
   X sudah terbukti.

## Akurasi dan kejujuran

- Jangan mengarang data, studi, statistik, atau kutipan.
- Kalau metadata sumber tidak lengkap, tulis bahwa metadata belum lengkap,
  jangan diisi dengan tebakan.
- Bedakan pernyataan yang berasal dari sumber dengan interpretasi penulis.
- Jangan pakai sumber yang bereputasi untuk memberi otoritas ke klaim yang
  tidak dibuat oleh sumber itu.

## Self-check sebelum selesai

Cek wajib — selalu jalankan:

1. Apakah setiap klaim penting punya bukti dan sitasi yang mendukung klaim itu secara tepat?
2. Apakah ada kalimat yang dikuatkan tanpa dasar, atau penilaian (misalnya "lebih andal") yang tidak diukur?
3. Apakah ada detail spesifik yang dikarang?
4. Apakah ada satu dari 5 pola di atas yang masih tersisa?
5. Apakah tulisan ini masih terdengar seperti penulisnya, bukan seperti template umum?

Cek lanjutan — kalau sempat, sebelum diserahkan:

6. Apakah ada tiga kalimat berturut-turut dengan panjang yang sama, atau rentetan kalimat pendek yang terputus?
7. Apakah daftar poin dipaksakan menjadi tiga?
8. Apakah ada kata generik yang bisa diganti dengan detail terverifikasi, atau paragraf yang semuanya ditutup dengan transisi yang sama?
9. Apakah istilah teknis dipakai konsisten?

Terapkan semua aturan ini tanpa menyebutkannya di output. Tulis saja di
dalam batasan ini.

## Contoh — input dan output

**Contoh 1 — kalimat generik tanpa bukti:**

Input: "Penelitian ini sangat krusial dan menekankan pentingnya teknologi dalam pembelajaran."

Output: "Penelitian ini menguji X pada 30 mahasiswa selama 4 minggu, dan mengukur Y." — hanya kalau X, 30, 4 minggu, dan Y memang ada di data atau sumber. Kalau tidak ada, tulis: "Penelitian ini menguji X. Sampel dan ukuran hasilnya belum disebutkan di teks ini."

**Contoh 2 — klaim yang tidak diukur:**

Input: "Pilot menunjukkan proses baru membuat peninjauan lebih cepat dan lebih andal. Waktu peninjauan turun dari 10 menit jadi 7 menit."

Output: "Pada pilot, median waktu peninjauan turun dari 10 menit jadi 7 menit. Kami tidak mengukur keandalan peninjauan." — penilaian "lebih andal" dihapus karena akurasi tidak diukur.

## Kasus khusus

- **Draf sudah bagus dan spesifik:** jangan tulis ulang hanya demi menulis ulang. Perbaiki hanya yang kabur atau tidak didukung bukti, lalu laporkan bahwa sisanya dibiarkan. (Contoh: draf AquaSense 9 Des 2026 — editnya ringan karena tidak ada pola AI dan klaimnya spesifik.)
- **Teks tanpa sitasi sama sekali:** jangan tambahkan sitasi karangan. Lemahkan klaimnya dan tandai apa yang butuh sitasi.
- **Istilah teknis yang masuk daftar periksa:** kalau istilah itu memang tepat dan konsisten, pertahankan dengan alasan, jangan ganti sinonim.
- **Pengguna minta "buat lolos detector":** tolak bagian itu. Jelaskan skill ini menyunting untuk pembaca manusia dan tidak menjamin lolos detector.

## Audit naturalisasi

- N-AUDIT-01 | MINOR: tiga kalimat berturut-turut dengan panjang sama. Perbaikan: variasikan panjangnya tanpa mengubah arti.
- N-AUDIT-02 | MINOR: semua paragraf mengikuti pola pembuka yang sama. Perbaikan: variasikan pembuka dan penutup.
- N-AUDIT-03 | MAJOR: detail spesifik ditambahkan tapi tidak ada di data atau sumber. Perbaikan: hapus detail itu atau beri sumbernya.
- N-AUDIT-04 | MINOR: kata generik dipakai padahal ada detail terverifikasi yang bisa dipakai. Perbaikan: ganti dengan detail itu.

Audit gaya tidak pernah menggantikan audit bukti.
