// Chip kecil berwarna untuk menampilkan genre film.
import 'package:flutter/material.dart';

import '../utils/genre_style.dart';

class LabelGenre extends StatelessWidget {
  const LabelGenre({super.key, required this.genre, this.besar = false});

  final String genre;
  final bool besar;

  @override
  Widget build(BuildContext context) {
    final gaya = gayaGenre(genre);
    final ukuranTeks = besar ? 14.0 : 11.0;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: gaya.warna,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: besar ? 14 : 8,
          vertical: besar ? 6 : 3,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(gaya.ikon, size: ukuranTeks + 4, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              genre,
              style: TextStyle(
                color: Colors.white,
                fontSize: ukuranTeks,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
