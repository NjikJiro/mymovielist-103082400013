// Daftar genre yang didukung beserta warna dan ikon khas masing-masing.
import 'package:flutter/material.dart';

const List<String> daftarGenre = [
  'Action',
  'Drama',
  'Comedy',
  'Horror',
  'Sci-Fi',
];

class GenreStyle {
  const GenreStyle(this.warna, this.ikon);

  final Color warna;
  final IconData ikon;
}

const Map<String, GenreStyle> _gaya = {
  'Action': GenreStyle(Color(0xFFD84315), Icons.flash_on),
  'Drama': GenreStyle(Color(0xFF6A1B9A), Icons.water_drop),
  'Comedy': GenreStyle(Color(0xFFEF8F00), Icons.mood),
  'Horror': GenreStyle(Color(0xFF37474F), Icons.visibility),
  'Sci-Fi': GenreStyle(Color(0xFF1565C0), Icons.satellite_alt),
};

const GenreStyle _gayaDefault = GenreStyle(Colors.blueGrey, Icons.local_movies);

GenreStyle gayaGenre(String genre) => _gaya[genre] ?? _gayaDefault;
