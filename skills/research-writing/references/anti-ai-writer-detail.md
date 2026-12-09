# Detail isi anti-ai-writer — ringkasan adaptasi ROS

Sumber: https://github.com/mchardyan/anti-ai-writer
Versi yang dirujuk: v2.0.0
Dicek: 17 Nov 2026

Dokumen ini adalah ringkasan dengan kata-kata sendiri, bukan salinan verbatim. Daftar lengkapnya tetap ada di repo asal.

## 1. Identitas repo asal

- Nama: anti-ai-writer
- Pemilik: mchardyan
- Deskripsi rilis: skill untuk mengurangi pola statistik dan stilistika yang umum pada tulisan hasil AI, fokus pada tulisan akademik dan ilmiah Bahasa Indonesia.
- Format: Claude Skill, dengan file instruksi utama dan file daftar kata.

## 2. File yang ada

Repo asal, saat dicek, berisi tiga file di root:

- `README.md`
- `SKILL.md`
- `blacklisted-words.md`

Koreksi path: README asal menyebut `references/banned-words.md`, tapi path itu 404. File daftar kata yang sebenarnya ada adalah `blacklisted-words.md` di root.

Tidak ada file LICENSE yang terlihat di root saat dicek. Itu sebabnya dokumen ini tidak menyalin isi file asal secara verbatim.

## 3. README — detail

README memuat:

- Judul rilis v2.0.0 dengan label Anti-AI-Slop Writing for Indonesian Academic Writing.
- Deskripsi rilis: skill baru yang dirancang untuk mengurangi pola umum tulisan AI.
- Daftar ciri tulisan AI yang ditargetkan, dalam tujuh sampai delapan kategori pola.
- Fokus rilis dalam enam poin: naturalisasi prosa, pengurangan pola repetitif, variasi panjang kalimat dan sintaksis, pengurangan kosakata dan pembuka generik, prosa yang lebih konkret dan berbasis bukti, dan perlindungan terhadap data dan kutipan yang dikarang.
- Catatan penting: skill ditujukan untuk meningkatkan kualitas dan kealamian tulisan, bukan untuk menjamin teks akan lolos dari AI detector tertentu. Sistem deteksi punya keterbatasan dan hasilnya bisa berbeda antar alat dan versi.
- Daftar file: SKILL.md sebagai instruksi utama, dan file daftar kata sebagai referensi.

## 4. SKILL.md — detail per bagian

### 4.1 Header dan arahan umum

File ini punya tabel nama dan deskripsi skill, lalu arahan versi 2. Teks yang dihasilkan harus menghindari pola penulisan AI yang bisa dideteksi secara statistik, untuk semua jenis teks.

### 4.2 Sebelum menulis

Muat daftar kata dan frasa yang dilarang dulu. Jangan pakai kata atau frasa di daftar itu. Kalau terlintas, ganti dengan alternatif yang konkret dan spesifik, atau susun ulang kalimatnya.

### 4.3 Aturan struktur — 11 aturan

1. Jangan jadikan tiga sebagai default.
2. Jangan biarkan panjang kalimat seragam, dan jangan ada tiga kalimat berturut-turut dengan panjang sama.
3. Jangan pakai parataxis sebagai pola default. Sambungkan gagasan.
4. Jangan beri bobot sama ke argumen dan counterpoint secara berulang.
5. Jangan pakai nada penyemangat korporat yang generik.
6. Jangan paksa semua paragraf mengikuti struktur yang sama.
7. Jangan pakai bullet point berlebihan.
8. Jangan buka dengan pengumuman peran.
9. Jangan pakai struktur paralel yang sama di semua bagian.
10. Jangan default ke konstruksi pasif.
11. Biarkan paragraf berakhir mendadak sesekali.

### 4.4 Aturan tanda baca — 5 aturan

1. Em dash maksimal satu per 500 kata.
2. Tanda seru maksimal satu per 1.000 kata.
3. Elipsis hanya saat benar-benar menggantung, maksimal satu per tulisan.
4. Titik koma dianjurkan.
5. Titik dua dipakai untuk menyiapkan payoff.

### 4.5 Yang dilakukan sebagai pengganti — 10 arahan

1. Spesifik, bukan umum.
2. Tunjukkan, jangan hanya mendeskripsikan.
3. Pakai angka yang nyata.
4. Sebut hal yang nyata.
5. Sertakan gesekan, keraguan, atau kekacauan.
6. Pakai kontraksi.
7. Rujuk waktu, tempat, dan konteks.
8. Biarkan kalimat kadang tidak rapi.
9. Jangan mengarang anekdot atau menyajikan hipotesis sebagai kenyataan.
10. Pakai kata yang kurang obvious.

### 4.6 Akurasi dan kejujuran — 4 aturan

1. Jangan mengarang data, studi, atau statistik.
2. Jangan mengarang kutipan.
3. Ambil posisi yang jelas saat bukti kuat.
4. Pakai nama, perusahaan, dan tanggal yang nyata dan bisa diverifikasi.

### 4.7 Aturan format — 5 aturan

1. Jangan pakai markdown header dalam tulisan media sosial, email, atau tulisan kasual.
2. Jangan bold frasa acak untuk penekanan di media sosial.
3. Jangan pakai emoji sebagai bullet point.
4. Jangan buka dengan penanda thread.
5. Jangan tumpuk hashtag, dan jangan pakai markdown dalam konteks teks polos.

### 4.8 Kalibrasi suara

Sesuaikan dengan suara orang yang dituliskan. Pertimbangkan apakah orang itu memakai kata kasar atau slang, menulis panjang atau pendek, humor seperti apa, apa yang tidak akan pernah dia katakan, dan platform apa yang dituju. Default kalau tidak diketahui: langsung, sedikit informal, pakai kontraksi, kadang mulai dengan kata sambung, tidak menjelaskan berlebihan, dan percaya pembaca.

### 4.9 Self-check — 11 poin

Checklist sebelum setiap output, yang mencakup: cek kata terlarang, cek tiga kalimat sama panjang, cek parataxis, cek pengelompokan tiga, cek hedging, cek em dash berlebih, cek konstruksi pasif, cek paragraf yang semuanya berakhir dengan transisi, cek fabrikasi detail, cek apakah tulisan ini bisa ditulis oleh AI mana pun untuk siapa pun, dan cek apakah masih terdengar seperti ChatGPT. Terapkan semua aturan secara diam-diam, tanpa menyebutkannya di output.

## 5. blacklisted-words.md — detail per bagian

### 5.1 Pendahuluan file

File ini menyatakan bahwa daftarnya adalah penanda tulisan AI yang sudah teridentifikasi secara statistik lewat beberapa riset dan analisis. Instruksinya: jangan pernah pakai kata-kata ini, ganti dengan alternatif yang lebih konkret atau susun ulang kalimatnya.

### 5.2 Kosakata terlarang

Satu paragraf panjang berisi puluhan kata tunggal. Kategorinya sudah dirangkum di modul 12 bagian 3.3. Kata-katanya mencakup kata kerja dan kata sifat yang berarti mendalami, dinamis, krusial, rumit, teliti berlebihan, memperkuat, meraih, menegaskan, interaksi, multidimensi, memupuk, memanfaatkan, memfasilitasi, mencakup, sangat penting, inovatif terobosan, mutakhir, mengubah permainan, transformatif, merevolusi, mulus, tangguh di luar konteks teknik, komprehensif, berusaha keras, yang disebutkan sebelumnya, memanfaatkan, memelopori, menavigasi secara kiasan, menampilkan, menyoroti, menekankan, meningkatkan, belum pernah terjadi sebelumnya, luar biasa, menakjubkan, mendalam, dan sejenisnya.

Dokumen ini tidak menyalin daftar lengkapnya verbatim. Untuk daftar lengkapnya, lihat file asal di repo mchardyan.

### 5.3 Frasa terlarang

Daftar frasa dalam bentuk bullet, sekitar tiga puluh entri. Kategorinya: pembuka yang menyatakan catatan, ajakan memulai, penanda inti, pola kontras bukan hanya X tapi Y, pola di sinilah X berperan, pembuka cakupan dari X hingga Y, penanda akhir, ajakan membawa ke level berikutnya, dan penutup sopan yang generik dalam email.

### 5.4 Pembuka kalimat dan paragraf yang dilarang

Daftar pembuka singkat, sekitar lima belas entri. Kategorinya: persetujuan generik, pujian terhadap pertanyaan, pernyataan kesediaan yang berlebihan, pengumuman sebagai AI atau model bahasa, dan transisi seperti selain itu, lebih lanjut, menariknya, dan perlu dicatat.

### 5.5 Ciri khas kata pembuka per model AI

Bagian ini mencantumkan kata pembuka yang cenderung dipakai oleh ChatGPT, Claude, Grok, Gemini, dan DeepSeek. Tujuannya sebagai peringatan, bukan sebagai aturan larangan yang berdiri sendiri.

### 5.6 Kosakata khas AI per periode

Bagian ini memberi konteks historis dalam tiga periode: era GPT-4, era GPT-4o, dan era GPT-5 dan seterusnya. Masing-masing periode mencantumkan kata yang dominan pada masanya.

## 6. Cara memakai detail ini di ROS

- Pakai ringkasan ini sebagai peta, bukan sebagai pengganti file asal.
- Saat menulis, muat modul 12, bukan file asal secara langsung.
- Saat audit, cek bukti dulu, baru cek gaya.
- Kalau ada konflik antara aturan gaya asal dengan prinsip ROS, ikuti ROS.
