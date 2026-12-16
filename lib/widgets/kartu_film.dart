// Kartu film reusable: versi "tiket" untuk Daftar Film (dengan gestur
// tap/long-press/double-tap) dan versi landscape untuk Beranda.
import 'package:flutter/material.dart';

import '../models/film.dart';
import '../utils/genre_style.dart';
import '../utils/tanggal.dart';
import 'label_genre.dart';
import 'poster_film.dart';

class KartuFilm extends StatelessWidget {
  const KartuFilm({
    super.key,
    required this.film,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
  });

  final Film film;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onDoubleTap;

  static const double _tinggi = 100;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final warna = gayaGenre(film.genre).warna;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: SizedBox(
          height: _tinggi,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Sobekan tiket: rating di sisi kiri dengan warna genre.
              Container(
                width: 62,
                color: warna,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFD54F),
                      size: 20,
                    ),
                    Text(
                      film.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Text(
                      '/10',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                  ],
                ),
              ),
              const _GarisSobek(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                  child: Row(
                    children: [
                      PosterFilm(film: film, heroTag: 'poster-${film.id}'),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              film.judul,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: teks.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            LabelGenre(genre: film.genre),
                            const SizedBox(height: 4),
                            Text(
                              formatTanggal(film.tglTonton),
                              maxLines: 1,
                              style: teks.labelSmall,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Garis putus-putus vertikal pemisah sobekan tiket.
class _GarisSobek extends StatelessWidget {
  const _GarisSobek();

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme.outlineVariant;
    return SizedBox(
      width: 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          10,
          (_) => Container(width: 2, height: 4, color: warna),
        ),
      ),
    );
  }
}

class KartuFilmMini extends StatelessWidget {
  const KartuFilmMini({super.key, required this.film, this.onTap});

  final Film film;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 230,
        child: Stack(
          fit: StackFit.expand,
          children: [
            PosterFilm(
              film: film,
              lebar: 230,
              tinggi: double.infinity,
              sudut: 18,
              ukuranTeks: 44,
            ),
            // Bayangan gelap di bawah supaya teks putih terbaca.
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
            Positioned(top: 10, left: 10, child: LabelGenre(genre: film.genre)),
            Positioned(
              left: 12,
              right: 12,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    film.judul,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${formatTanggal(film.tglTonton)}  •  '
                    '${film.rating.toStringAsFixed(1)}★',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
