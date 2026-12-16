// Halaman Detail: header berwarna genre dengan poster bertumpuk, judul besar,
// chip genre, rating bintang, tanggal, catatan di Card, dan FAB kamera.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/genre_style.dart';
import '../utils/tanggal.dart';
import '../widgets/bintang_rating.dart';
import '../widgets/dialog_hapus_film.dart';
import '../widgets/label_genre.dart';
import '../widgets/poster_film.dart';
import 'film_edit_page.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  const FilmDetailPage({super.key, required this.filmId});

  final String filmId;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    // Film dicari ulang di dalam Obx agar hasil edit / poster baru langsung tampil.
    return Obx(() {
      final film = c.cariFilm(filmId);
      if (film == null) return Scaffold(appBar: AppBar());

      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          title: const Text('Detail Film'),
          actions: [
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Get.to(() => FilmEditPage(filmId: film.id)),
            ),
            IconButton(
              tooltip: 'Hapus',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => tampilkanDialogHapus(film, tutupDetail: true),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HeaderDetail(film: film),
              _IsiDetail(film: film),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Get.to(() => KameraFilmPage(filmId: film.id)),
          icon: const Icon(Icons.photo_camera),
          label: Text(
            film.posterPath == null ? 'Ambil Poster' : 'Ganti Poster',
          ),
        ),
      );
    });
  }
}

/// Stack: latar gradien warna genre, lalu poster dan judul bertumpuk di atasnya.
class _HeaderDetail extends StatelessWidget {
  const _HeaderDetail({required this.film});

  final Film film;

  static const double _tinggiLatar = 200;
  static const double _tinggiPoster = 170;

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.paddingOf(context).top;
    final warna = gayaGenre(film.genre).warna;
    final teks = Theme.of(context).textTheme;

    return SizedBox(
      height: atas + _tinggiLatar + _tinggiPoster / 2,
      child: Stack(
        children: [
          Container(
            height: atas + _tinggiLatar,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color.lerp(warna, Colors.black, 0.45)!, warna],
              ),
            ),
            alignment: Alignment.centerRight,
            child: Icon(
              gayaGenre(film.genre).ikon,
              size: 160,
              color: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(blurRadius: 12, color: Colors.black38),
                    ],
                  ),
                  child: PosterFilm(
                    film: film,
                    lebar: 120,
                    tinggi: _tinggiPoster,
                    sudut: 14,
                    ukuranTeks: 36,
                    heroTag: 'poster-${film.id}',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        LabelGenre(genre: film.genre, besar: true),
                        const SizedBox(height: 8),
                        Text(
                          film.judul,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: teks.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IsiDetail extends StatelessWidget {
  const _IsiDetail({required this.film});

  final Film film;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: _KotakInfo(
                  judul: 'Rating',
                  isi: BintangRating(rating: film.rating, ukuran: 22),
                  keterangan: '${film.rating.toStringAsFixed(1)} / 10',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KotakInfo(
                  judul: 'Ditonton',
                  isi: Icon(Icons.event, color: tema.colorScheme.primary),
                  keterangan: formatTanggal(film.tglTonton),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.format_quote_rounded,
                        color: tema.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Catatan',
                        style: tema.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    film.catatan.isEmpty ? 'Tidak ada catatan.' : film.catatan,
                    style: tema.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KotakInfo extends StatelessWidget {
  const _KotakInfo({
    required this.judul,
    required this.isi,
    required this.keterangan,
  });

  final String judul;
  final Widget isi;
  final String keterangan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(judul, style: teks.labelMedium),
            const SizedBox(height: 6),
            FittedBox(fit: BoxFit.scaleDown, child: isi),
            const SizedBox(height: 4),
            Text(
              keterangan,
              style: teks.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
