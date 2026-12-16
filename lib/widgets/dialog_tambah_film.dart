// Dialog Form tambah film: SIMPAN menambah lewat controller, BATAL menutup tanpa simpan.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/navigasi.dart';
import '../utils/notifikasi.dart';
import 'form_film.dart';

class DialogTambahFilm extends StatefulWidget {
  const DialogTambahFilm({super.key});

  @override
  State<DialogTambahFilm> createState() => _DialogTambahFilmState();
}

class _DialogTambahFilmState extends State<DialogTambahFilm> {
  final c = Get.find<FilmController>();
  final _form = FormFilmData();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_form.valid()) {
      notifError('Judul wajib diisi minimal 2 karakter.');
      return;
    }
    final film = _form.keFilm(c.buatId());
    c.tambahFilm(film);
    kembali();
    notifTambahBerhasil(film.judul);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      icon: const Icon(Icons.movie_filter),
      title: const Text('Tambah Film'),
      content: SizedBox(width: 420, child: FormFilm(data: _form)),
      actions: [
        TextButton(onPressed: kembali, child: const Text('BATAL')),
        FilledButton.icon(
          onPressed: _simpan,
          icon: const Icon(Icons.save),
          label: const Text('SIMPAN'),
        ),
      ],
    );
  }
}
