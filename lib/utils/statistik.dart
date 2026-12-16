// Fungsi-fungsi statistik murni (tanpa widget) untuk daftar film.
import '../models/film.dart';

/// Rata-rata rating dibulatkan 2 desimal, 0.0 untuk list kosong.
double hitungRataRating(List<Film> daftar) {
  if (daftar.isEmpty) return 0.0;
  double total = 0;
  for (final film in daftar) {
    total += film.rating;
  }
  return (total / daftar.length * 100).round() / 100;
}

/// Genre yang paling sering muncul, "Belum ada" untuk list kosong.
/// Jika jumlahnya seri, genre yang lebih dulu muncul yang dipilih.
String genreTerbanyak(List<Film> daftar) {
  if (daftar.isEmpty) return 'Belum ada';

  final Map<String, int> jumlahPerGenre = {};
  for (final film in daftar) {
    jumlahPerGenre.update(film.genre, (n) => n + 1, ifAbsent: () => 1);
  }

  var genreTop = jumlahPerGenre.keys.first;
  jumlahPerGenre.forEach((genre, jumlah) {
    if (jumlah > jumlahPerGenre[genreTop]!) genreTop = genre;
  });
  return genreTop;
}

/// Film dengan rating >= [minRating], diurutkan dari rating tertinggi.
List<Film> filterFavorit(List<Film> daftar, double minRating) {
  final hasil = daftar.where((film) => film.rating >= minRating).toList();
  hasil.sort((a, b) => b.rating.compareTo(a.rating));
  return hasil;
}
