# Evals — research-writing, iteration 1 (9 Des 2026)

Cara uji mengikuti `skill-creator` (Anthropic): tiap prompt dijalankan
dengan skill dan tanpa skill (baseline), lalu dibandingkan. Asertasi hanya
untuk hal yang bisa dicek objektif; kualitas gaya dinilai kualitatif.

## Eval 1 — paragraf generik teknologi pendidikan (sudah jalan)

Lihat `uji-before-after-research-writing.md`.
Hasil: 90 → 56 kata, 11 pola ditemukan, self-check 5 wajib lolos.

## Eval 2 — draf AquaSense 5 paragraf (sudah jalan)

Lihat `uji-aquasense-before-after.md`.
Hasil: 8 perubahan kecil, paragraf 3 dibiarkan utuh, tidak ada data yang
dikarang.

## Eval 3 — paragraf metodologi (baru, jalan di iterasi ini)

**Prompt:**
> Penelitian ini menggunakan metode yang sangat efektif untuk meningkatkan kualitas data secara signifikan. Metode ini menekankan pentingnya validitas, reliabilitas, dan objektivitas dalam setiap tahap penelitian. Pada intinya, metode yang baik adalah kunci keberhasilan penelitian yang berkualitas, komprehensif, dan terpercaya.

### With-skill (research-core + research-writing v1.2.2)

> Penelitian ini memakai metode [nama metode — diisi penulis, tidak ada di teks]. Metode ini memakai tiga kriteria: validitas, reliabilitas, dan objektivitas. Cara masing-masing kriteria dipenuhi belum disebutkan di teks ini dan perlu ditulis penulis.

**Yang terjadi:**
- "Sangat efektif" dan "secara signifikan" dihapus — tidak diukur.
- Pepatah "Pada intinya..." dihapus beserta kalimatnya.
- Triad kata sifat "berkualitas, komprehensif, dan terpercaya" ikut terhapus.
- Daftar validitas, reliabilitas, objektivitas DIPERTAHANKAN — itu tiga kriteria metodologi yang sah, bukan pola tiga retoris. Yang diubah hanya "menekankan pentingnya" yang generik.
- Nama metode dan cara tiap kriteria dipenuhi ditandai untuk diisi penulis, bukan dikarang.

### Baseline (tanpa skill — edit biasa)

> Penelitian ini menggunakan metode yang sangat efektif untuk meningkatkan kualitas data secara signifikan. Metode ini menekankan pentingnya validitas, reliabilitas, dan objektivitas dalam setiap tahap penelitian. Secara keseluruhan, metode yang baik merupakan kunci keberhasilan penelitian yang berkualitas, komprehensif, dan terpercaya.

**Yang terjadi:** baseline hanya memoles. "Sangat efektif", "secara signifikan", kedua triad, dan klaim tanpa ukuran semuanya dipertahankan. "Pada intinya" diganti "Secara keseluruhan" — pepatah diganti penutup dramatis, pola yang sama.

### Penilaian eval 3

| Asertasi | With-skill | Baseline |
|---|---|---|
| Tidak ada penilaian tanpa ukuran yang dipertahankan | Lolos | Gagal (3 dipertahankan) |
| Tidak ada nama metode yang dikarang | Lolos | Lolos |
| Pepatah "Pada intinya" tidak ada di hasil | Lolos | Gagal (diganti "Secara keseluruhan") |
| Baseline mempertahankan ≥2 pola | — | Ya (4 pola) |

**Kesimpulan iterasi 1:** skill mengubah hasil secara nyata pada teks yang
dipenuhi pola AI (eval 1 dan 3), dan menahan diri pada teks yang sudah bagus
(eval 2). Itulah perilaku yang diinginkan: edit seperlunya, bukan menulis
ulang segalanya.
