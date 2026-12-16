// Menampilkan rating 0-10 sebagai 5 bintang (penuh, setengah, atau kosong).
import 'package:flutter/material.dart';

class BintangRating extends StatelessWidget {
  const BintangRating({super.key, required this.rating, this.ukuran = 16});

  final double rating;
  final double ukuran;

  IconData _ikonKe(int i) {
    final nilai = rating / 2 - i;
    if (nilai >= 1) return Icons.star_rounded;
    if (nilai >= 0.5) return Icons.star_half_rounded;
    return Icons.star_border_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          Icon(_ikonKe(i), size: ukuran, color: const Color(0xFFFFB300)),
      ],
    );
  }
}
