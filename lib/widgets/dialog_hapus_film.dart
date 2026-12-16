// Dialog konfirmasi hapus film yang dipakai di Daftar Film dan halaman Detail.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/navigasi.dart';
import '../utils/notifikasi.dart';

/// [tutupDetail] = true jika dipanggil dari halaman Detail, supaya setelah
/// film dihapus pengguna kembali ke daftar.
void tampilkanDialogHapus(Film film, {bool tutupDetail = false}) {
  final c = Get.find<FilmController>();

  Get.dialog(
    AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded, size: 40),
      title: const Text('Hapus Film'),
      content: Text('Hapus film ${film.judul}?', textAlign: TextAlign.center),
      actions: [
        TextButton(onPressed: kembali, child: const Text('BATAL')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
          onPressed: () {
            kembali();
            if (tutupDetail) kembali();
            c.hapusFilm(film.id);
            notifHapusBerhasil(film.judul);
          },
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
