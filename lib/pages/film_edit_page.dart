// Halaman Edit: form ter-prefill dari data film, tombol BATAL dan PERBARUI.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/navigasi.dart';
import '../utils/notifikasi.dart';
import '../widgets/form_film.dart';

class FilmEditPage extends StatefulWidget {
  const FilmEditPage({super.key, required this.filmId});

  final String filmId;

  @override
  State<FilmEditPage> createState() => _FilmEditPageState();
}

class _FilmEditPageState extends State<FilmEditPage> {
  final c = Get.find<FilmController>();
  late final FormFilmData _form = FormFilmData(awal: c.cariFilm(widget.filmId));

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _perbarui() {
    if (!_form.valid()) {
      notifError('Judul wajib diisi minimal 2 karakter.');
      return;
    }
    final film = _form.keFilm(widget.filmId);
    c.updateFilm(film);
    kembali();
    notifEditBerhasil(film.judul);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FormFilm(data: _form),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: kembali,
                  icon: const Icon(Icons.close),
                  label: const Text('BATAL'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _perbarui,
                  icon: const Icon(Icons.check),
                  label: const Text('PERBARUI'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
