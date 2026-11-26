# Akuisisi dan Pengelolaan Data Desa Wisata Manggarai Raya
## Identitas Mahasiswa & Mata Kuliah
* Nama: Gabriela Arnaiz Lopita
* NIM: 2501010326
* Email: 2501010326@instiki.ac.id
* Mata Kuliah: Akuisisi dan Manajemen Data (BIFP-243)
* Dosen Pengampu: Dr. I Gede Totok Suryawan, S.Kom., M.T.
* Sektor: Pariwisata dan Kebudayaan (Labuan Bajo, Kabupaten Manggarai Barat, NTT)

## Deskripsi

Proyek ini mengumpulkan dan mengintegrasikan data terkait wilayah dan objek wisata di Manggarai Raya, yang mencakup Kabupaten Manggarai Barat, Manggarai, dan Manggarai Timur. Proses akuisisi menggunakan dataset resmi Kementerian Pariwisata, data OpenStreetMap melalui Overpass API, serta tabel administratif dari Wikipedia bahasa Indonesia.

Wilayah penelitian meliputi:
- Kabupaten Manggarai Barat
- Kabupaten Manggarai
- Kabupaten Manggarai Timur
1. Mengumpulkan data objek atau tempat wisata di Manggarai Raya.
2. Membersihkan dan menyiapkan data agar dapat dianalisis.
3. Menggabungkan informasi dari beberapa sumber.
4. Mengidentifikasi persebaran dan karakteristik data wisata.
5. Mendokumentasikan sumber serta keterbatasan data.
Data diakses melalui Katalog Data Kementerian Pariwisata.
- Portal: https://katalogdata.kemenpar.go.id/
- API: https://katalogdata.kemenpar.go.id/api/3/action
- Resource ID: 0119776f-6fbd-4961-ac5d-5039d4336b1a
Pengambilan data dilakukan melalui CKAN API menggunakan resource_show dan datastore_search.

Catatan: Pada salah satu eksekusi, data nasional yang berhasil diperoleh berjumlah 10 baris dan belum ditemukan data yang cocok dengan wilayah Manggarai Raya. Hal ini tidak membuktikan bahwa wilayah tersebut tidak memiliki desa wisata.
Data objek wisata dikumpulkan melalui OpenStreetMap menggunakan Overpass API.
- OpenStreetMap: https://www.openstreetmap.org/
- Overpass API: https://overpass-api.de/
Data ini merupakan data pemetaan terbuka berbasis kontribusi pengguna dan tidak otomatis menunjukkan status resmi suatu desa wisata.
Wikipedia digunakan untuk memperoleh informasi administratif berupa daftar kecamatan dan desa/kelurahan.

Halaman yang digunakan:
- https://id.wikipedia.org/wiki/Kabupaten_Manggarai_Barat
- https://id.wikipedia.org/wiki/Kabupaten_Manggarai
- https://id.wikipedia.org/wiki/Kabupaten_Manggarai_Timur
Tahapan pengolahan data meliputi:
1. Pengumpulan data dari Kementerian Pariwisata, OpenStreetMap, dan Wikipedia.
2. Pemeriksaan struktur dan kelengkapan data.
3. Pembersihan data dan penyeragaman nama wilayah.
4. Ekstraksi informasi administratif.
5. Penggabungan data berdasarkan kesesuaian wilayah.
6. Pemeriksaan jumlah record dan data duplikat.

## Hasil utama

- Dataset terintegrasi: **911 baris data dan 36 kolom** (berdasarkan `data/output/metadata.json`).
- File hasil akhir: `data/output/desa_wisata_manggarai_raya_terintegrasi.csv`.
- Data hasil pembersihan dan pengolahan tersedia di `data/processed/`.
- Data mentah dan bukti sumber tersedia di `data/raw/`.

## Struktur repository

```text
.
UTS-DAM/
├── data/
│   ├── raw/
│   │   ├── osm_overpass_manggarai_barat.json
│   │   ├── osm_overpass_manggarai.json
│   │   ├── osm_overpass_manggarai_timur.json
│   │   ├── wikipedia_kab_manggarai_barat.html
│   │   ├── wikipedia_kab_manggarai.html
│   │   ├── wikipedia_kab_manggarai_timur.html
│   │   └── robots_id_wikipedia.txt
│   │
│   ├── processed/
│   │   ├── osm_manggarai_raya_bersih.csv
│   │   └── wikipedia_kecamatan_manggarai_raya.csv
│   │
│   └── output/
│       ├── osm_manggarai_raya_gabungan.json
│       ├── desa_wisata_manggarai_raya_terintegrasi.csv
│       ├── desa_wisata_manggarai_raya_terintegrasi.json
│       ├── metadata.json
│       └── laporan_dataset_manggarai_raya.html
│
└── docs/
    ├── provenance.md
    └── data_ethics_checklist.md```

