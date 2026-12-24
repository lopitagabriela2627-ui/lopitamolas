# ERD Database Inventarisasi Manggarai Raya

## Tujuan
ERD ini memodelkan dataset akhir inventarisasi objek dan entitas Manggarai Raya. Model dibuat berdasarkan 911 record dataset CSV, bukan dengan menambahkan transaksi atau ulasan yang tidak tersedia pada sumber.

## Diagram ERD

```mermaid
erDiagram
    KABUPATEN ||--o{ OBJEK : memiliki
    KATEGORI ||--o{ OBJEK : mengelompokkan

    KABUPATEN {
        INTEGER kabupaten_id PK
        TEXT nama_kabupaten UK
        INTEGER jumlah_kecamatan_administratif
        INTEGER jumlah_desa_administratif
        INTEGER jumlah_kelurahan_administratif
        TEXT key_kab UK
    }

    KATEGORI {
        INTEGER kategori_id PK
        TEXT nama_kategori UK
    }

    OBJEK {
        INTEGER osm_id PK
        INTEGER kabupaten_id FK
        INTEGER kategori_id FK
        REAL latitude
        REAL longitude
        TEXT nama
        TEXT place
        TEXT tourism
        TEXT metode_wilayah
        TEXT wikidata
        TEXT key_desa
    }
```

## Entitas, atribut, dan kunci

### 1. KABUPATEN
Menyimpan identitas dan ringkasan administrasi kabupaten.
- **Primary Key:** `kabupaten_id`
- **Unique Key:** `nama_kabupaten`, `key_kab`
- Atribut ringkasan: jumlah kecamatan, desa, dan kelurahan administratif.

### 2. KATEGORI
Menyimpan kelompok klasifikasi yang ada pada dataset akhir.
- **Primary Key:** `kategori_id`
- **Unique Key:** `nama_kategori`
- Nilai kategori berdasarkan data: `objek_wisata` dan `wilayah`.

### 3. OBJEK
Menyimpan satu record objek/entitas dari OpenStreetMap.
- **Primary Key:** `osm_id` (ID elemen OpenStreetMap).
- **Foreign Key:** `kabupaten_id` mengacu ke `KABUPATEN(kabupaten_id)`.
- **Foreign Key:** `kategori_id` mengacu ke `KATEGORI(kategori_id)`.
- `place`, `tourism`, dan `wikidata` boleh NULL karena tidak semua record memiliki tag tersebut.
- Latitude harus berada pada rentang -90 sampai 90 dan longitude -180 sampai 180.

## Kardinalitas dan relasi
1. Satu kabupaten dapat memiliki banyak objek; satu objek tercatat pada satu kabupaten (1:N).
2. Satu kategori dapat digunakan oleh banyak objek; satu objek memiliki satu kategori (1:N).

## Alasan normalisasi
Informasi kabupaten dan kategori dipisahkan dari tabel objek untuk mengurangi pengulangan data. Tabel OBJEK menyimpan foreign key, sehingga nama kabupaten dan nama kategori tidak perlu ditulis berulang pada setiap baris. Ringkasan jumlah kecamatan/desa/kelurahan disimpan di tabel KABUPATEN karena nilainya merupakan ringkasan tingkat kabupaten, bukan atribut masing-masing objek.

## Catatan integritas data
- Dataset sumber berisi 911 baris dan 911 nilai `osm_id` unik.
- Tiga kabupaten yang tercatat: Manggarai Barat, Manggarai, dan Manggarai Timur.
- Dua kategori yang tercatat: objek_wisata dan wilayah.
- Dataset merupakan inventarisasi objek/entitas yang dipetakan di OpenStreetMap, bukan daftar resmi seluruh desa wisata tersertifikasi.
