// Form film yang dipakai bersama oleh Dialog Tambah dan halaman Edit (DRY).
// FormFilmData menyimpan controller input; FormFilm hanya menggambar field-nya.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../utils/genre_style.dart';
import '../utils/tanggal.dart';
import '../utils/validator.dart';

class FormFilmData {
  FormFilmData({Film? awal})
    : judul = TextEditingController(text: awal?.judul),
      catatan = TextEditingController(text: awal?.catatan),
      genre = (awal?.genre ?? daftarGenre.first).obs,
      rating = (awal?.rating ?? 7.0).obs,
      tglTonton = (awal?.tglTonton ?? DateTime.now()).obs,
      _posterPath = awal?.posterPath;

  final kunciForm = GlobalKey<FormState>();
  final TextEditingController judul;
  final TextEditingController catatan;
  final RxString genre;
  final RxDouble rating;
  final Rx<DateTime> tglTonton;
  final String? _posterPath;

  bool valid() => kunciForm.currentState?.validate() ?? false;

  Film keFilm(String id) => Film(
    id: id,
    judul: judul.text.trim(),
    genre: genre.value,
    rating: rating.value,
    tglTonton: tglTonton.value,
    catatan: catatan.text.trim(),
    posterPath: _posterPath,
  );

  /// Wajib dipanggil di dispose() milik State pemilik form.
  void dispose() {
    judul.dispose();
    catatan.dispose();
  }
}

class FormFilm extends StatelessWidget {
  const FormFilm({super.key, required this.data});

  final FormFilmData data;

  Future<void> _pilihTanggal(BuildContext context) async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: data.tglTonton.value,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      helpText: 'Tanggal Tonton',
    );
    if (hasil != null) data.tglTonton.value = hasil;
  }

  @override
  Widget build(BuildContext context) {
    const jarak = SizedBox(height: 12);

    return Form(
      key: data.kunciForm,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: data.judul,
            textCapitalization: TextCapitalization.words,
            validator: validasiJudul,
            decoration: const InputDecoration(
              labelText: 'Judul',
              prefixIcon: Icon(Icons.title),
            ),
          ),
          jarak,
          TextFormField(
            controller: data.catatan,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Catatan',
              alignLabelWithHint: true,
              prefixIcon: Icon(Icons.sticky_note_2_outlined),
            ),
          ),
          jarak,
          DropdownButtonFormField<String>(
            initialValue: data.genre.value,
            decoration: const InputDecoration(
              labelText: 'Genre',
              prefixIcon: Icon(Icons.category_outlined),
            ),
            items: [
              for (final genre in daftarGenre)
                DropdownMenuItem(
                  value: genre,
                  child: Row(
                    children: [
                      Icon(
                        gayaGenre(genre).ikon,
                        size: 18,
                        color: gayaGenre(genre).warna,
                      ),
                      const SizedBox(width: 8),
                      Text(genre),
                    ],
                  ),
                ),
            ],
            onChanged: (pilihan) {
              if (pilihan != null) data.genre.value = pilihan;
            },
          ),
          jarak,
          Obx(
            () => Row(
              children: [
                const Icon(Icons.star_rounded, color: Color(0xFFFFB300)),
                const SizedBox(width: 6),
                const Text('Rating'),
                Expanded(
                  child: Slider(
                    value: data.rating.value,
                    min: 0,
                    max: 10,
                    divisions: 20,
                    label: data.rating.value.toStringAsFixed(1),
                    onChanged: (nilai) => data.rating.value = nilai,
                  ),
                ),
                SizedBox(
                  width: 32,
                  child: Text(
                    data.rating.value.toStringAsFixed(1),
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: Theme.of(context).colorScheme.outline),
              ),
              leading: const Icon(Icons.event_available),
              title: const Text('Tanggal Tonton'),
              subtitle: Text(formatTanggal(data.tglTonton.value)),
              trailing: const Icon(Icons.edit_calendar),
              onTap: () => _pilihTanggal(context),
            ),
          ),
        ],
      ),
    );
  }
}
