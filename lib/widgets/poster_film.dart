// Widget poster film: tampilkan foto dari kamera, atau placeholder berupa
// inisial judul dengan motif lubang pita film dan warna sesuai genre.
import 'dart:io';

import 'package:flutter/material.dart';

import '../models/film.dart';
import '../utils/genre_style.dart';

class PosterFilm extends StatelessWidget {
  const PosterFilm({
    super.key,
    required this.film,
    this.lebar = 56,
    this.tinggi = 56,
    this.sudut = 12,
    this.ukuranTeks = 20,
    this.heroTag,
  });

  final Film film;
  final double lebar;
  final double tinggi;
  final double sudut;
  final double ukuranTeks;

  /// Jika diisi, poster dibungkus Hero untuk animasi transisi ke Detail.
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final path = film.posterPath;
    final adaFoto = path != null && File(path).existsSync();

    final poster = ClipRRect(
      borderRadius: BorderRadius.circular(sudut),
      child: SizedBox(
        width: lebar,
        height: tinggi,
        child: adaFoto
            ? Image.file(File(path), fit: BoxFit.cover)
            : _placeholder(),
      ),
    );

    return heroTag == null ? poster : Hero(tag: heroTag!, child: poster);
  }

  /// Dua huruf awal dari judul, contoh "Laskar Pelangi" -> "LP".
  String get _inisial {
    final kata = film.judul
        .trim()
        .split(RegExp(r'\s+'))
        .where((k) => k.isNotEmpty)
        .toList();
    if (kata.isEmpty) return '?';
    final huruf = kata.take(2).map((k) => k[0]).join();
    return huruf.toUpperCase();
  }

  Widget _placeholder() {
    final warna = gayaGenre(film.genre).warna;
    // Motif pita hanya untuk poster yang cukup tinggi.
    final tampilkanPita = tinggi >= 80;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(-0.6, -0.6),
          radius: 1.3,
          colors: [
            Color.lerp(warna, Colors.white, 0.25)!,
            Color.lerp(warna, Colors.black, 0.55)!,
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (tampilkanPita) ...[
            const Positioned(top: 6, left: 0, right: 0, child: _Pita()),
            const Positioned(bottom: 6, left: 0, right: 0, child: _Pita()),
          ],
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Text(
                _inisial,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ukuranTeks,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Deretan lubang kecil seperti tepi pita film seluloid.
class _Pita extends StatelessWidget {
  const _Pita();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, ukuran) {
        final jumlah = (ukuran.maxWidth / 14).floor().clamp(1, 40);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            jumlah,
            (_) => Container(
              width: 6,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        );
      },
    );
  }
}
