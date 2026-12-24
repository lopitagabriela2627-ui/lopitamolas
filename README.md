# Inventarisasi Objek dan Entitas Pariwisata Manggarai Raya

## Identitas Mahasiswa & Mata Kuliah
- Nama: Gabriela Arnaiz Lopita
- NIM: 2501010326
- Program Studi: Informatika
- Mata Kuliah: Akuisisi dan Manajemen Data (BIFP-243)
- Dosen Pengampu: Dr. I Gede Totok Suryawan, S.Kom., M.T.
- Cakupan: Kabupaten Manggarai Barat, Manggarai, dan Manggarai Timur, NTT.

## Deskripsi Proyek
Proyek ini mengakuisisi dan mengintegrasikan inventarisasi objek serta entitas yang dipetakan di OpenStreetMap untuk wilayah Manggarai Raya. Data pendukung berupa tabel administrasi kecamatan dari Wikipedia bahasa Indonesia dan dataset Desa Wisata Berkelanjutan Tersertifikasi 2025 dari Kementerian Pariwisata.

**Catatan:** dataset utama merupakan inventarisasi objek/entitas OSM. Data tersebut bukan daftar resmi desa wisata atau daftar objek wisata tersertifikasi.

## Sumber Data
1. **OpenStreetMap melalui Overpass API** — https://www.openstreetmap.org/ dan https://overpass-api.de/api/interpreter. Lisensi ODbL 1.0; atribusi kepada OpenStreetMap contributors.
2. **Kementerian Pariwisata** — https://katalogdata.kemenpar.go.id/dataset/jumlah-desa-wisata-berkelanjutan-tersertifikasi-tahun-2025. Resource ID: `0119776f-6fbd-4961-ac5d-5039d4336b1a`. Data yang berhasil diunduh berjumlah 10 record; tidak ditemukan record dari Manggarai Raya. Ini tidak membuktikan bahwa wilayah tersebut tidak memiliki desa wisata.
3. **Wikipedia bahasa Indonesia** — tabel administrasi dari:
   - https://id.wikipedia.org/wiki/Kabupaten_Manggarai_Barat
   - https://id.wikipedia.org/wiki/Kabupaten_Manggarai
   - https://id.wikipedia.org/wiki/Kabupaten_Manggarai_Timur
   Lisensi CC BY-SA 4.0.

## Tahapan Transformasi dan Integrasi
1. Menyimpan respons API dan halaman HTML asli di `data/raw/` tanpa mengubah isi mentah.
2. Mengekstrak elemen JSON OSM menjadi tabel.
3. Membersihkan nama, koordinat, kategori, dan informasi kabupaten.
4. Mengekstrak tabel administrasi kecamatan dari halaman Wikipedia.
5. Meringkas data administrasi menjadi satu baris per kabupaten.
6. Menggabungkan data OSM dengan ringkasan administrasi memakai kunci kabupaten yang dinormalisasi dan `validate="m:1"`. Penggabungan kecamatan tidak dipaksakan karena sumber OSM tidak menyediakan kecocokan kecamatan yang konsisten.
7. Memeriksa jumlah record, duplikasi, distribusi kabupaten, lalu menyimpan dataset final dan metadata.

## Hasil Dataset
- Dataset utama OSM: **911 baris**.
- Dataset final: **15 kolom**.
- Distribusi record:
  - Manggarai Barat: 669
  - Manggarai: 84
  - Manggarai Timur: 158
- Data administrasi Wikipedia yang diekstrak: 34 kecamatan.
- Kolom tambahan administratif: jumlah kecamatan, jumlah desa, dan jumlah kelurahan pada tingkat kabupaten.
- Dataset Kementerian Pariwisata digunakan sebagai pembanding; tidak ada record yang cocok dengan tiga kabupaten Manggarai Raya.

**Dataset akhir:** `data/output/desa_wisata_manggarai_raya_terintegrasi.csv`

**Metadata:** `data/output/metadata.json`

## Struktur Repository
```
.
├── data/
│   ├── raw/          # Data mentah hasil unduhan/API/scraping
│   ├── processed/    # Data hasil pembersihan dan transformasi
│   └── output/       # Dataset akhir dan metadata
├── docs/             # Dokumentasi sumber, etika data, dan ERD
│   └── erd.md

├── logs/             # Log proses akuisisi dan pengolahan
├── notebooks/        # Notebook utama proyek
│   └── UTS_DAM_2501010326.ipynb
├── reports/          # Laporan, ringkasan, dan visualisasi
├── src/              # Script pendukung dan skema database
│   └── schema.sql

├── README.md
└── README_PERTEMUAN_09.md
```

## Rancangan Database (ERD)
ERD proyek tersedia pada `docs/erd.md`. Model relasional terdiri dari tiga tabel:
- `kabupaten` dengan `kabupaten_id` sebagai Primary Key.
- `kategori` dengan `kategori_id` sebagai Primary Key.
- `objek` dengan `osm_id` sebagai Primary Key serta `kabupaten_id` dan `kategori_id` sebagai Foreign Key.

DDL SQLite dan constraint tersedia pada `src/schema.sql`. Relasi satu-ke-banyak dibuat dari kabupaten ke objek dan kategori ke objek. Foreign key SQLite perlu diaktifkan dengan `PRAGMA foreign_keys = ON;` pada setiap koneksi.

## Keterbatasan
- OpenStreetMap merupakan peta kolaboratif; kelengkapan dan klasifikasi objek bergantung pada kontribusi pemetaan.
- Data bounding box perlu ditinjau kembali untuk memastikan setiap entitas berada di batas kabupaten yang dimaksud.
- Ringkasan administrasi berlaku pada tingkat kabupaten, bukan penentuan kecamatan setiap objek.
- Ketiadaan record pada dataset Kementerian Pariwisata tidak dapat diartikan sebagai ketiadaan desa wisata di wilayah tersebut.

## Cara Menjalankan
Buka notebook `notebooks/UTS_DAM_2501010326.ipynb` di Google Colab, hubungkan Google Drive jika diminta, lalu jalankan sel dari atas ke bawah. Periksa output aktual dan file yang dihasilkan sebelum pengumpulan.
