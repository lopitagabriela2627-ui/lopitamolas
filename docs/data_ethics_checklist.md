# Data Ethics Checklist

| Butir | Bukti |
|---|---|
| 1. Sumber & kepemilikan data jelas | Kemenpar (pemerintah), OpenStreetMap contributors, Wikipedia (3 artikel kabupaten) - URL ada di docs/provenance.md |
| 2. Lisensi diperiksa | Kemenpar: lisensi tidak dinyatakan pada portal (tangkapan halaman, tgl akses 2026-11-26); OSM: ODbL 1.0; Wikipedia: CC BY-SA 4.0 |
| 3. Ketentuan portal/ToS dipatuhi | Overpass: 3 request kecil + jeda + retry/backoff; Wikipedia: robots.txt dicek (file raw tersimpan), User-Agent jelas |
| 4. Pemeriksaan data pribadi (PII) | Pemindaian regex email/telepon/NIK: tidak ada temuan; kolom kontak/alamat OSM dibuang |
| 5. Quasi-identifier dinilai | Kolom wilayah/tahun saja: tahun_awal_sertifikasi, desa_wisata, desa_kelurahan, kecamatan, kabupaten_kota, provinsi - level entitas wilayah, bukan individu |
| 6. Minimisasi data | Hanya kolom yang dibutuhkan disimpan pada data/processed |
| 7. Penyimpanan & integritas | MD5 setiap file raw dicatat di docs/provenance.md; raw tidak diubah |
| 8. Atribusi & transparansi | Atribusi sumber di README; hasil gabungan mengikuti ODbL/CC BY-SA (share-alike) |
| 9. Dampak & penggunaan wajar | Untuk tujuan akademik; tidak ada profiling individu; scraping 3 halaman dengan jeda 2 detik |
