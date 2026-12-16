// Tab Daftar Film: pencarian, chip filter genre, chip urutan, ListView, dan FAB tambah.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/genre_style.dart';
import '../widgets/chip_filter.dart';
import '../widgets/dialog_hapus_film.dart';
import '../widgets/dialog_tambah_film.dart';
import '../widgets/kartu_film.dart';
import '../widgets/tampilan_kosong.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  static const Map<Urutan, String> _labelUrutan = {
    Urutan.tanggal: 'Tanggal',
    Urutan.rating: 'Rating',
    Urutan.judul: 'Judul',
  };

  /// FAB tidak langsung membuka form: tampilkan Snackbar dengan action TAMBAH.
  void _tawarkanTambah(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Mau tambah film?'),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'TAMBAH',
            onPressed: () => Get.dialog(const DialogTambahFilm()),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    // ScaffoldMessenger sendiri agar Snackbar muncul di tab ini dan FAB ikut naik.
    return ScaffoldMessenger(
      child: Scaffold(
        appBar: AppBar(title: const Text('Daftar Film')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                onChanged: c.cari,
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  hintText: 'Cari judul film...',
                  prefixIcon: Icon(Icons.search),
                  isDense: true,
                ),
              ),
            ),
            _barisChip(
              Obx(
                () => Row(
                  children: [
                    ChipFilter(
                      label: 'Semua',
                      ikon: Icons.grid_view_rounded,
                      aktif: c.filterGenre.value.isEmpty,
                      onTap: () => c.gantiFilter(''),
                    ),
                    for (final genre in daftarGenre)
                      ChipFilter(
                        label: genre,
                        ikon: gayaGenre(genre).ikon,
                        warna: gayaGenre(genre).warna,
                        aktif: c.filterGenre.value == genre,
                        onTap: () => c.gantiFilter(genre),
                      ),
                  ],
                ),
              ),
            ),
            _barisChip(
              Obx(
                () => Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(Icons.swap_vert, size: 20),
                    ),
                    for (final kriteria in Urutan.values)
                      ChipFilter(
                        label: _labelUrutan[kriteria]!,
                        aktif: c.urutan.value == kriteria,
                        ikon: c.urutan.value != kriteria
                            ? null
                            : (c.urutNaik.value
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward),
                        onTap: () => c.gantiUrutan(kriteria),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: Obx(() {
                final daftar = c.filmTampil;
                if (daftar.isEmpty) {
                  final katalogKosong = c.daftarFilm.isEmpty;
                  return TampilanKosong(
                    judul: katalogKosong
                        ? 'Katalog masih kosong'
                        : 'Tidak ada film yang cocok',
                    pesan: katalogKosong
                        ? 'Tekan tombol + untuk mencatat film pertamamu.'
                        : 'Ganti filter genre atau kata kunci pencarian.',
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.only(top: 4, bottom: 88),
                  itemCount: daftar.length,
                  itemBuilder: (_, i) {
                    final film = daftar[i];
                    return KartuFilm(
                      key: ValueKey(film.id),
                      film: film,
                      onTap: () =>
                          Get.to(() => FilmDetailPage(filmId: film.id)),
                      onLongPress: () =>
                          Get.to(() => FilmEditPage(filmId: film.id)),
                      onDoubleTap: () => tampilkanDialogHapus(film),
                    );
                  },
                );
              }),
            ),
          ],
        ),
        // Builder: context di bawah ScaffoldMessenger milik tab ini.
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton(
            tooltip: 'Tambah film',
            onPressed: () => _tawarkanTambah(ctx),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  Widget _barisChip(Widget isi) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: isi,
    );
  }
}
