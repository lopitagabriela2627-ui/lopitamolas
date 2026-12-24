-- Skema SQLite untuk Inventarisasi Objek dan Entitas Manggarai Raya
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS objek;
DROP TABLE IF EXISTS kategori;
DROP TABLE IF EXISTS kabupaten;

CREATE TABLE kabupaten (
    kabupaten_id INTEGER PRIMARY KEY,
    nama_kabupaten TEXT NOT NULL UNIQUE,
    key_kab TEXT NOT NULL UNIQUE,
    jumlah_kecamatan_administratif INTEGER NOT NULL CHECK (jumlah_kecamatan_administratif >= 0),
    jumlah_desa_administratif INTEGER NOT NULL CHECK (jumlah_desa_administratif >= 0),
    jumlah_kelurahan_administratif INTEGER NOT NULL CHECK (jumlah_kelurahan_administratif >= 0)
);

CREATE TABLE kategori (
    kategori_id INTEGER PRIMARY KEY,
    nama_kategori TEXT NOT NULL UNIQUE
        CHECK (nama_kategori IN ('objek_wisata', 'wilayah'))
);

CREATE TABLE objek (
    osm_id INTEGER PRIMARY KEY,
    kabupaten_id INTEGER NOT NULL,
    kategori_id INTEGER NOT NULL,
    latitude REAL NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude REAL NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    nama TEXT NOT NULL,
    place TEXT,
    tourism TEXT,
    metode_wilayah TEXT NOT NULL,
    wikidata TEXT,
    key_desa TEXT NOT NULL,

    CONSTRAINT fk_objek_kabupaten
        FOREIGN KEY (kabupaten_id)
        REFERENCES kabupaten(kabupaten_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_objek_kategori
        FOREIGN KEY (kategori_id)
        REFERENCES kategori(kategori_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE INDEX idx_objek_kabupaten ON objek(kabupaten_id);
CREATE INDEX idx_objek_kategori ON objek(kategori_id);
CREATE INDEX idx_objek_nama ON objek(nama);

-- Data referensi kategori. ID kabupaten dimasukkan dari hasil ekstraksi
-- ringkasan administratif; bukan dibuat dari asumsi urutan data.
INSERT INTO kategori (kategori_id, nama_kategori) VALUES
    (1, 'objek_wisata'),
    (2, 'wilayah');

-- Data kabupaten diambil dari data/processed/ringkasan_administrasi_kabupaten.csv
INSERT INTO kabupaten
(kabupaten_id, nama_kabupaten, key_kab, jumlah_kecamatan_administratif,
 jumlah_desa_administratif, jumlah_kelurahan_administratif)
VALUES
    (1, 'Manggarai Barat', 'manggarai barat', 12, 164, 5),
    (2, 'Manggarai', 'manggarai', 12, 145, 26),
    (3, 'Manggarai Timur', 'manggarai timur', 10, 159, 17);

-- Verifikasi relasi:
-- SELECT o.osm_id, o.nama, k.nama_kabupaten, c.nama_kategori
-- FROM objek o
-- JOIN kabupaten k ON o.kabupaten_id = k.kabupaten_id
-- JOIN kategori c ON o.kategori_id = c.kategori_id;
