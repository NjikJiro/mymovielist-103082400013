// Card statistik Beranda: Total Film, Rata Rating, dan Genre Top.
import 'package:flutter/material.dart';

class KartuStatistik extends StatelessWidget {
  const KartuStatistik({
    super.key,
    required this.totalFilm,
    required this.rataRating,
    required this.genreTop,
  });

  final int totalFilm;
  final double rataRating;
  final String genreTop;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: Colors.black38,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
        child: IntrinsicHeight(
          child: Row(
            children: [
              _Metrik(
                ikon: Icons.local_movies,
                nilai: '$totalFilm',
                label: 'Total Film',
              ),
              const VerticalDivider(width: 1),
              _Metrik(
                ikon: Icons.star_rounded,
                nilai: rataRating.toStringAsFixed(2),
                label: 'Rata Rating',
              ),
              const VerticalDivider(width: 1),
              _Metrik(
                ikon: Icons.emoji_events,
                nilai: genreTop,
                label: 'Genre Top',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metrik extends StatelessWidget {
  const _Metrik({required this.ikon, required this.nilai, required this.label});

  final IconData ikon;
  final String nilai;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: tema.colorScheme.primaryContainer,
              child: Icon(ikon, size: 20, color: tema.colorScheme.primary),
            ),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                nilai,
                style: tema.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tema.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
