// Pembungkus Get.snackbar: satu warna dan ikon berbeda untuk tiap jenis aksi.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void _tampilkan({
  required String judul,
  required String pesan,
  required Color warna,
  required IconData ikon,
  SnackPosition posisi = SnackPosition.BOTTOM,
}) {
  Get.snackbar(
    judul,
    pesan,
    snackPosition: posisi,
    backgroundColor: warna,
    colorText: Colors.white,
    icon: Icon(ikon, color: Colors.white),
    margin: const EdgeInsets.all(12),
    borderRadius: 14,
    duration: const Duration(milliseconds: 2200),
  );
}

void notifTambahBerhasil(String judulFilm) => _tampilkan(
  judul: 'Berhasil Ditambahkan',
  pesan: '"$judulFilm" masuk ke katalog kamu.',
  warna: const Color(0xFF2E7D32),
  ikon: Icons.check_circle,
);

void notifEditBerhasil(String judulFilm) => _tampilkan(
  judul: 'Berhasil Diperbarui',
  pesan: 'Data "$judulFilm" sudah diperbarui.',
  warna: const Color(0xFF1565C0),
  ikon: Icons.edit,
);

void notifHapusBerhasil(String judulFilm) => _tampilkan(
  judul: 'Film Dihapus',
  pesan: '"$judulFilm" dihapus dari katalog.',
  warna: const Color(0xFFE65100),
  ikon: Icons.delete_sweep,
);

void notifError(String pesan) => _tampilkan(
  judul: 'Periksa Lagi',
  pesan: pesan,
  warna: const Color(0xFFC62828),
  ikon: Icons.error_outline,
  posisi: SnackPosition.TOP,
);

void notifInfo(String judul, String pesan) => _tampilkan(
  judul: judul,
  pesan: pesan,
  warna: const Color(0xFF00695C),
  ikon: Icons.info_outline,
);
