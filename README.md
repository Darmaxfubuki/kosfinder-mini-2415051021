# KosFinder Mini

Aplikasi Flutter sederhana untuk mencari daftar kos lokal, melihat lokasi dan harga per bulan, serta menandai kos favorit.

## Fitur Utama

- Menampilkan 6 data kos lokal (dummy data, tanpa backend/package tambahan).
- Pencarian nama kos secara *case-insensitive*.
- *Empty state* (`Kos tidak ditemukan`) saat hasil pencarian kosong.
- Tombol favorit (ikon hati) pada setiap kartu kos (tersimpan di memori selama aplikasi berjalan).

## Menjalankan Aplikasi

```bash
flutter run -d chrome
```

## Pengujian & Analisis Statis

```bash
flutter analyze
flutter test
```
