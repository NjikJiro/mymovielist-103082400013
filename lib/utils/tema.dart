// Definisi tema terang dan gelap agar warna konsisten di semua halaman.
import 'package:flutter/material.dart';

class TemaAplikasi {
  TemaAplikasi._();

  static const Color warnaUtama = Color(0xFF0E7C7B);
  static const List<Color> gradienHeader = [
    Color(0xFF0B3C49),
    Color(0xFF0E7C7B),
    Color(0xFF17A398),
  ];

  static ThemeData get terang => _buat(Brightness.light);
  static ThemeData get gelap => _buat(Brightness.dark);

  static ThemeData _buat(Brightness kecerahan) {
    final skema = ColorScheme.fromSeed(
      seedColor: warnaUtama,
      brightness: kecerahan,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: skema,
      appBarTheme: const AppBarTheme(centerTitle: true),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: skema.surfaceContainerHighest.withValues(alpha: 0.4),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
