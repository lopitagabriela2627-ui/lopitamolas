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

## Upload ke GitHub

Jika folder ini sudah diekstrak di Windows, klik dua kali `UPLOAD_KE_GITHUB.bat`. Script akan menyiapkan Git, menghubungkan repository GitHub, membuat commit, lalu menjalankan push ke branch `main`. Git for Windows harus sudah terpasang dan kamu perlu menyelesaikan login GitHub jika diminta.

## Cara menjalankan

1. Buka file `UTS_DAM_2501010326.ipynb` di [Google Colab](https://colab.research.google.com/).
2. Jalankan sel notebook secara berurutan dari atas ke bawah.
3. Notebook menggunakan koneksi internet untuk mengakses sumber data API dan halaman web; hasil akuisisi disimpan ke folder `data/`.

## Sumber data

1. **Kementerian Pariwisata** – [Dataset Desa Wisata Berkelanjutan Tersertifikasi Tahun 2025](https://katalogdata.kemenpar.go.id/dataset/jumlah-desa-wisata-berkelanjutan-tersertifikasi-tahun-2025).
2. **OpenStreetMap** – melalui [Overpass API](https://overpass-api.de/api/interpreter), lisensi ODbL 1.0.
3. **Wikipedia bahasa Indonesia** – artikel Kabupaten Manggarai Barat, Kabupaten Manggarai, dan Kabupaten Manggarai Timur, lisensi CC BY-SA 4.0.

Rincian URL, tanggal akses, lisensi, nama file, dan checksum MD5 tercantum pada [`docs/provenance.md`](docs/provenance.md). Pemeriksaan etika dan minimisasi data dirangkum pada [`docs/data_ethics_checklist.md`](docs/data_ethics_checklist.md).

## Catatan

Jumlah baris adalah jumlah record pada dataset terintegrasi, bukan jumlah desa wisata tersertifikasi. Data dari tiap sumber memiliki cakupan dan kategori berbeda; perhatikan kolom `kategori`, `kabupaten`, dan `status_desa_wisata_kemenpar` saat melakukan analisis.
