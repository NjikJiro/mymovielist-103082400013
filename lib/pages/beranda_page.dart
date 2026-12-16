// Tab Beranda: header gradient + Card statistik bertumpuk (Stack),
// film terbaru (ListView horizontal), dan daftar favorit.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../controllers/profil_controller.dart';
import '../models/film.dart';
import '../utils/tema.dart';
import '../widgets/kartu_film.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/label_genre.dart';
import '../widgets/poster_film.dart';
import '../widgets/tampilan_kosong.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  static const double _tinggiHeader = 190;
  static const double _tumpang = 70;

  void _bukaDetail(Film film) => Get.to(() => FilmDetailPage(filmId: film.id));

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _headerDenganStatistik(context, c),
        const _JudulBagian(ikon: Icons.schedule, teks: 'Film Terbaru'),
        SizedBox(
          height: 140,
          child: Obx(() {
            final terbaru = c.filmTerbaru;
            if (terbaru.isEmpty) {
              return const TampilanKosong(
                judul: 'Belum ada film',
                pesan: 'Tambahkan dari tab Daftar Film.',
                ringkas: true,
              );
            }
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: terbaru.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => KartuFilmMini(
                film: terbaru[i],
                onTap: () => _bukaDetail(terbaru[i]),
              ),
            );
          }),
        ),
        const _JudulBagian(
          ikon: Icons.military_tech,
          teks: 'Peringkat Favorit (8+)',
        ),
        Obx(() {
          final favorit = c.favorit;
          if (favorit.isEmpty) {
            return const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('Belum ada film dengan rating 8 ke atas.'),
            );
          }
          return Column(
            children: [
              for (var i = 0; i < favorit.length; i++)
                _BarisPeringkat(
                  peringkat: i + 1,
                  film: favorit[i],
                  onTap: () => _bukaDetail(favorit[i]),
                ),
            ],
          );
        }),
        const SizedBox(height: 24),
      ],
    );
  }

  /// Stack: Container gradient di lapisan bawah, Card statistik di atasnya
  /// sehingga sebagian kartu menutupi bagian bawah header.
  Widget _headerDenganStatistik(BuildContext context, FilmController c) {
    final profil = Get.find<ProfilController>();
    final atas = MediaQuery.paddingOf(context).top;
    final teks = Theme.of(context).textTheme;

    return Stack(
      children: [
        Container(
          height: atas + _tinggiHeader,
          padding: EdgeInsets.fromLTRB(20, atas + 20, 20, 0),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: TemaAplikasi.gradienHeader,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hai, ${profil.namaPanggilan}!',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: teks.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Film apa yang kamu tonton hari ini?',
                        style: teks.bodyMedium?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
              const Icon(Icons.movie_filter, color: Colors.white54, size: 40),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            atas + _tinggiHeader - _tumpang,
            16,
            0,
          ),
          child: Obx(
            () => KartuStatistik(
              totalFilm: c.totalFilm,
              rataRating: c.rataRating,
              genreTop: c.genreTop,
            ),
          ),
        ),
      ],
    );
  }
}

class _JudulBagian extends StatelessWidget {
  const _JudulBagian({required this.ikon, required this.teks});

  final IconData ikon;
  final String teks;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
      child: Row(
        children: [
          Icon(ikon, size: 20, color: tema.colorScheme.primary),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              teks,
              overflow: TextOverflow.ellipsis,
              style: tema.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Satu baris peringkat favorit: nomor bermedali, poster kecil, judul, rating.
class _BarisPeringkat extends StatelessWidget {
  const _BarisPeringkat({
    required this.peringkat,
    required this.film,
    required this.onTap,
  });

  final int peringkat;
  final Film film;
  final VoidCallback onTap;

  static const _warnaMedali = [
    Color(0xFFFFC107),
    Color(0xFFB0BEC5),
    Color(0xFFCD7F32),
  ];

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final medali = peringkat <= 3
        ? _warnaMedali[peringkat - 1]
        : tema.colorScheme.surfaceContainerHighest;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: medali,
              child: Text(
                '#$peringkat',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: peringkat <= 3
                      ? Colors.black87
                      : tema.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 12),
            PosterFilm(film: film, lebar: 44, tinggi: 44, sudut: 10),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    film.judul,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  LabelGenre(genre: film.genre),
                ],
              ),
            ),
            Text(
              film.rating.toStringAsFixed(1),
              style: tema.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: tema.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
