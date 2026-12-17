# README Pertemuan 9 — Transformasi Data
## Proyek: Inventarisasi Objek dan Entitas Pariwisata Manggarai Raya

**Mahasiswa:** Gabriela Arnaiz Lopita  
**NIM:** 2501010326  
**Program Studi:** Informatika — INSTIKI  
**Mata Kuliah:** Akuisisi dan Manajemen Data (BIFP-243)  
**Dosen:** Dr. I Gede Totok Suryawan, S.Kom., M.T.

## 1. Tujuan
Tahap Pertemuan 9 bertujuan mentransformasikan dataset hasil integrasi agar lebih konsisten, mudah diperiksa, dan siap digunakan untuk analisis. Cakupan wilayah meliputi Kabupaten Manggarai Barat, Manggarai, dan Manggarai Timur, Nusa Tenggara Timur.

**Catatan istilah:** Dataset utama proyek merupakan inventarisasi objek dan entitas pariwisata yang dipetakan di OpenStreetMap. Dataset ini tidak boleh ditafsirkan sebagai daftar resmi desa wisata tersertifikasi. Dataset Kementerian Pariwisata digunakan sebagai sumber pembanding; hasil akuisisi yang tercatat pada notebook sebelumnya berisi 10 record dan tidak memiliki record yang cocok dengan tiga kabupaten sasaran.

## 2. Prasyarat
1. Jalankan notebook akuisisi, pembersihan, dan integrasi hingga variabel DataFrame `final` terbentuk.
2. Pastikan kolom yang akan diproses tersedia. Kode memeriksa beberapa kolom secara kondisional, sehingga hasil dapat berbeda sesuai struktur dataset.
3. Jalankan sel transformasi setelah proses integrasi, bukan secara terpisah sebelum variabel `final` tersedia.

## 3. Tahapan Transformasi
Kode transformasi yang disiapkan mencakup:

- **Persiapan data:** menyalin `final` agar data hasil integrasi awal tidak langsung ditimpa dan menyiapkan folder `data/processed/`.
- **Normalisasi kategori:** merapikan spasi, menyamakan kapitalisasi, serta menangani nilai kosong pada kolom kategori/wilayah yang tersedia.
- **Transformasi tanggal:** mendeteksi kolom yang namanya mengandung tanggal, date, waktu, atau datetime; kemudian menurunkan tahun, bulan, hari, dan indikator akhir pekan jika tanggal berhasil dibaca.
- **Normalisasi teks:** membuat kolom teks ternormalisasi serta fitur panjang nama dan jumlah kata apabila kolom sumber tersedia.
- **Pembuatan fitur turunan:** menandai ketersediaan nama, Wikidata, koordinat, kategori, ID OSM, dan menggabungkan informasi kabupaten-kategori jika kolom terkait tersedia.
- **Reshape:** membentuk ringkasan jumlah record menurut kabupaten dan kategori dalam format long dan wide.
- **Scaling:** menghitung Min-Max dan Z-Score untuk latitude dan longitude yang bertipe numerik.
- **Pemeriksaan kelompok kecil:** menghitung kombinasi kabupaten-kategori dengan jumlah record kurang dari tiga. Pemeriksaan ini hanya indikator awal, bukan bukti penerapan k-anonymity.
- **Ekspor dan dokumentasi:** menyimpan dataset hasil transformasi dan catatan parameter dalam format CSV/JSON.

## 4. Keluaran yang Direncanakan
Jika sel terkait berhasil dijalankan dan kolom prasyarat tersedia, keluaran disimpan pada `UTS-DAM/data/processed/`:

| Nama file | Keterangan |
|---|---|
| `hasil_transformasi_modul09.csv` | Dataset setelah transformasi |
| `mapping_kategori.json` | Pemetaan kategori hasil normalisasi |
| `scaler_params.json` | Parameter Min-Max dan Z-Score |
| `desa_wisata_long.csv` | Ringkasan format long |
| `desa_wisata_wide.csv` | Ringkasan format wide |
| `pemeriksaan_kelompok.csv` | Pemeriksaan ukuran kelompok kabupaten-kategori |
| `catatan_transformasi.json` | Ringkasan jumlah baris/kolom dan tahapan transformasi |

File yang bersifat kondisional hanya terbentuk apabila kolom yang diperlukan tersedia. Periksa folder keluaran setelah eksekusi; jangan mencantumkan file sebagai hasil aktual jika file tersebut belum terbentuk.

## 5. Cara Menjalankan
1. Buka notebook proyek `UTS_DAM_2501010326.ipynb`.
2. Jalankan bagian akuisisi, cleaning, dan integrasi sampai variabel `final` tersedia.
3. Jalankan sel transformasi Pertemuan 9.
4. Periksa pesan keluaran, ukuran DataFrame, dan contoh beberapa baris.
5. Buka folder `data/processed/` dan pastikan file keluaran benar-benar tersimpan.
6. Catat jumlah baris dan kolom berdasarkan hasil eksekusi aktual, bukan angka perkiraan atau angka dari eksekusi lama.

## 6. Validasi dan Keterbatasan
- Normalisasi kapitalisasi tidak otomatis menyatukan sinonim atau variasi nama kategori; nilai kategori tetap perlu diperiksa.
- Kolom tanggal hanya ditransformasikan jika terdeteksi dan berhasil dikonversi.
- Scaling koordinat merupakan transformasi numerik untuk kebutuhan analisis, bukan perubahan koordinat geografis yang boleh dipakai sebagai latitude/longitude asli.
- Min-Max dan Z-Score dihitung dari dataset yang sedang diproses; parameter perlu disimpan agar transformasi dapat ditelusuri.
- Indikator kelompok berukuran kurang dari tiga bukan penilaian privasi menyeluruh. Data lokasi publik juga tetap perlu ditinjau sesuai konteks penggunaan.
- Sebelum menyatakan hasil final, periksa kesesuaian nama kolom pada kode transformasi dengan kolom dataset integrasi aktual. Contohnya, nama kolom status sertifikasi harus mengikuti nama yang benar-benar ada pada `final`.

## 7. Integritas Data
Data mentah pada `data/raw/` tidak diubah oleh tahap transformasi ini. Hasil pengolahan disimpan terpisah di `data/processed/`. Sumber, tanggal akses, lisensi, dan checksum dataset perlu dirujuk pada dokumentasi provenance proyek.

**Penting:** README ini mendokumentasikan rancangan dan keluaran yang diharapkan dari kode transformasi. Keluaran baru dapat disebut sebagai hasil aktual setelah notebook berhasil dijalankan dan file diverifikasi.
