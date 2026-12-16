# MyMovieList

Aplikasi Flutter untuk mencatat film yang sudah ditonton atau ingin ditonton. Project ini dibuat untuk UTS Take-Home mata kuliah **Pemrograman Perangkat Bergerak**, Fakultas Informatika, Telkom University, Semester Ganjil 2026/2027.

## Identitas

| | |
|---|---|
| Nama | Adyadma Renjiro |
| NIM | 103082400013 |
| Kelas | Se-07-02 |
| Repository | `mymovielist-103082400013` |

## Screenshot

Semua screenshot diambil dari aplikasi yang berjalan di emulator Android (Medium Phone, API 37).

| Beranda | Daftar Film | Filter Genre | FAB + Snackbar |
|---|---|---|---|
| ![Beranda](docs/screenshots/01_beranda.png) | ![Daftar Film](docs/screenshots/02_daftar_film.png) | ![Filter](docs/screenshots/03_filter_genre.png) | ![FAB](docs/screenshots/04_fab_snackbar.png) |

| Dialog Tambah | Validasi | DatePicker | Tambah Berhasil |
|---|---|---|---|
| ![Dialog](docs/screenshots/05_dialog_tambah.png) | ![Validasi](docs/screenshots/06_validasi.png) | ![DatePicker](docs/screenshots/07_datepicker.png) | ![Tambah](docs/screenshots/08_tambah_berhasil.png) |

| Detail | Edit | Edit Berhasil | Konfirmasi Hapus |
|---|---|---|---|
| ![Detail](docs/screenshots/09_detail.png) | ![Edit](docs/screenshots/10_edit.png) | ![Edit Berhasil](docs/screenshots/11_edit_berhasil.png) | ![Hapus](docs/screenshots/16_konfirmasi_hapus.png) |

| Kamera + Thumbnail | Kamera Depan | Pratinjau Foto | Poster Tersimpan |
|---|---|---|---|
| ![Kamera](docs/screenshots/12_kamera_capture.png) | ![Depan](docs/screenshots/13_kamera_depan.png) | ![Pratinjau](docs/screenshots/14_bottom_sheet.png) | ![Poster](docs/screenshots/15_poster_tersimpan.png) |

| Hapus Berhasil | Profil | Mode Gelap |
|---|---|---|
| ![Hapus Berhasil](docs/screenshots/17_hapus_berhasil.png) | ![Profil](docs/screenshots/18_profil.png) | ![Dark](docs/screenshots/19_dark_mode.png) |

## Fitur Utama

**Beranda**
- Header gradient dengan Card statistik yang menumpuk di atasnya (`Stack`). Card berisi Total Film, Rata Rating, dan Genre Top, dan ketiganya ikut berubah saat data berubah.
- Film Terbaru: `ListView` horizontal berisi maksimal 3 film dengan tanggal tonton paling baru.
- Peringkat Favorit: film dengan rating 8 ke atas, diurutkan dengan `filterFavorit`.

**Daftar Film**
- Kartu film bergaya tiket bioskop: sobekan kiri berwarna genre berisi rating, lalu poster, judul, genre, dan tanggal.
- Chip filter genre (Action, Drama, Comedy, Horror, Sci-Fi). Chip yang aktif berganti warna.
- Pencarian judul dan pilihan urutan (tanggal, rating, judul). Tap chip urutan yang sedang aktif untuk membalik arah naik/turun.
- FAB menampilkan Snackbar "Mau tambah film?" dengan action **TAMBAH**, yang membuka Dialog Form.
- Dialog Form berisi Judul (wajib, minimal 2 karakter), Catatan (3 baris), Dropdown Genre, Slider Rating 0–10 (step 0.5), dan DatePicker.
- Gestur pada kartu: **tap** membuka Detail, **long-press** membuka Edit, **double-tap** memunculkan konfirmasi "Hapus film [judul]?".

**Detail dan Edit**
- Detail menampilkan header berwarna genre dengan poster yang menumpuk di atasnya (animasi Hero dari kartu list), judul besar, chip genre, rating bintang, tanggal tonton, dan catatan di dalam Card.
- Jika belum ada foto, poster diganti placeholder berisi inisial judul dengan motif pita film.
- Halaman Edit memakai form yang sama dengan dialog tambah, sudah terisi data film, dengan tombol BATAL dan PERBARUI.

**Kamera**
- Preview kamera belakang sebagai default, tombol ganti kamera depan/belakang tanpa restart, dan tombol capture.
- Thumbnail 60x60 di pojok kanan atas. Tap thumbnail untuk membuka `ModalBottomSheet` berisi foto ukuran penuh, tombol Close, dan **Gunakan Foto Ini**.
- Foto yang dipilih disimpan sebagai poster lewat `controller.setPosterPath(id, path)`.

**Profil**
- Form biodata (Nama Lengkap, NIM, Kelas, Email) dengan ikon prefix, validasi, dan tombol Simpan.
- Toggle Mode Gelap memakai `Get.changeThemeMode`.

**Notifikasi `Get.snackbar`:** tambah (hijau), edit (biru), hapus (oranye), error validasi (merah), info (teal).

### Fitur Bonus

| Fitur | Keterangan |
|---|---|
| Hero Animation | Poster beranimasi dari kartu list ke header Detail |
| Search Bar Reactive | Pencarian judul lewat `kataKunci.obs` |
| Dark Mode Toggle | Switch di tab Profil, state di `ProfilController` |
| Sort Option | Chip urut tanggal, rating, atau judul (naik/turun) |
| Loading State | `CircularProgressIndicator` saat kamera dinyalakan dan saat capture |
| Empty State | Ilustrasi layar bioskop saat katalog kosong atau hasil filter kosong |

## Tech Stack

- Flutter 3.50 (stable) dan Dart 3.14
- [`get`](https://pub.dev/packages/get) ^4.7.3 untuk state management, dependency injection, navigasi, dan snackbar
- [`camera`](https://pub.dev/packages/camera) ^0.12.2 untuk preview, ganti kamera, dan capture
- `flutter_test` untuk unit test dan widget test

## Struktur Folder

```
lib/
  main.dart
  models/        film.dart
  controllers/   film_controller.dart, profil_controller.dart
  pages/         home_page.dart, beranda_page.dart, film_list_page.dart,
                 profil_page.dart, film_detail_page.dart,
                 film_edit_page.dart, kamera_page.dart
  utils/         statistik.dart, genre_style.dart, tanggal.dart,
                 validator.dart, notifikasi.dart, navigasi.dart, tema.dart
  widgets/       kartu_film.dart, chip_filter.dart, poster_film.dart,
                 label_genre.dart, bintang_rating.dart, kartu_statistik.dart,
                 tampilan_kosong.dart, form_film.dart,
                 dialog_tambah_film.dart, dialog_hapus_film.dart
test/
  statistik_test.dart      unit test fungsi statistik (9 test)
  alur_aplikasi_test.dart  widget test alur utama di layar 360x640 (8 test)
```

## Cara Menjalankan

```bash
git clone https://github.com/[USERNAME]/mymovielist-[NIM].git
cd mymovielist-[NIM]
flutter pub get
flutter run      # di emulator atau HP Android
flutter test     # menjalankan 17 test
flutter analyze
```

Fitur kamera butuh perangkat atau emulator yang punya kamera. Di emulator Android, atur kamera depan/belakang ke `Emulated` atau `Webcam0` lewat AVD Manager.

## Catatan Teknis

- **minSdk = 24.** Soal meminta minSdk 21, tetapi Flutter 3.50 mensyaratkan minimal API 24 (nilai `flutter.minSdkVersion` di toolchain), jadi nilai 21 tidak bisa di-build. Dipakai nilai terendah yang didukung.
- **Import `package:flutter/material.dart`.** Sejak Flutter 3.47 import ini ditandai deprecated dan diarahkan ke package `material_ui`. GetX 4.7 (`GetMaterialApp`, `Get.snackbar`) masih memakai `flutter/material.dart`, dan mencampur keduanya membuat tipe `ThemeData`/`ThemeMode` bentrok. Karena itu `flutter analyze` hanya menampilkan info deprecation (0 error, 0 warning).
- **Helper `kembali()`.** Di GetX 4.7, `Get.back()` hanya menutup snackbar jika ada snackbar yang sedang tampil, sehingga dialog tidak ikut tertutup. `Get.closeAllSnackbars()` juga baru mengubah status setelah animasinya selesai. Karena itu, saat snackbar terbuka, `kembali()` memakai `Get.close(1)` yang langsung menutup satu route. Kasus ini diuji di widget test "judul kosong menampilkan error inline dan tidak disimpan".

## Credit / Referensi

- Modul Praktikum Pemrograman Perangkat Bergerak, Laboratorium Praktikum Informatika, Telkom University (Modul 3–10)
- [Dokumentasi Flutter](https://docs.flutter.dev/)
- [Dokumentasi GetX](https://pub.dev/packages/get)
- [Flutter Cookbook: Take a picture using the camera](https://docs.flutter.dev/cookbook/plugins/picture-using-camera)
- [Contoh resmi package camera](https://pub.dev/packages/camera/example)
