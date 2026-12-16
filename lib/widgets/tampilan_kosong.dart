// Ilustrasi (bukan sekadar teks) saat katalog kosong atau hasil filter tidak ada.
import 'package:flutter/material.dart';

class TampilanKosong extends StatelessWidget {
  const TampilanKosong({
    super.key,
    required this.judul,
    required this.pesan,
    this.ringkas = false,
  });

  final String judul;
  final String pesan;

  /// Versi kecil untuk area terbatas (misalnya ListView horizontal Beranda).
  final bool ringkas;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final skala = ringkas ? 0.5 : 1.0;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24 * skala),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IlustrasiLayar(skala: skala),
            SizedBox(height: 16 * skala),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: tema.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: tema.textTheme.bodySmall?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ilustrasi layar bioskop sederhana dari widget bawaan Flutter.
class _IlustrasiLayar extends StatelessWidget {
  const _IlustrasiLayar({required this.skala});

  final double skala;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return SizedBox(
      width: 170 * skala,
      height: 130 * skala,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 0,
            child: Container(
              width: 150 * skala,
              height: 90 * skala,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14 * skala),
                gradient: LinearGradient(
                  colors: [skema.primaryContainer, skema.secondaryContainer],
                ),
                border: Border.all(color: skema.primary, width: 3 * skala),
              ),
              child: Icon(
                Icons.movie_creation_outlined,
                size: 48 * skala,
                color: skema.primary,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 12 * skala,
            child: Icon(
              Icons.weekend_rounded,
              size: 34 * skala,
              color: skema.tertiary,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 12 * skala,
            child: Icon(
              Icons.fastfood_rounded,
              size: 30 * skala,
              color: Colors.amber.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
