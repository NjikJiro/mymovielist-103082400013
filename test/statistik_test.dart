// Unit test untuk fungsi di lib/utils/statistik.dart.
import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

Film filmUji(String id, String genre, double rating) => Film(
  id: id,
  judul: 'Film $id',
  genre: genre,
  rating: rating,
  tglTonton: DateTime(2026, 12, 1),
  catatan: '',
);

void main() {
  final contoh = [
    filmUji('a', 'Drama', 8.5),
    filmUji('b', 'Sci-Fi', 9.0),
    filmUji('c', 'Drama', 6.0),
    filmUji('d', 'Horror', 7.0),
  ];

  group('hitungRataRating', () {
    test('list kosong menghasilkan 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('menghitung rata-rata rating', () {
      // (8.5 + 9.0 + 6.0 + 7.0) / 4 = 7.625 -> 7.63
      expect(hitungRataRating(contoh), 7.63);
    });

    test('hasil dibulatkan tepat 2 desimal', () {
      final hasil = hitungRataRating([
        filmUji('x', 'Action', 7.0),
        filmUji('y', 'Action', 8.0),
        filmUji('z', 'Action', 8.0),
      ]);
      expect(hasil, 7.67);
    });
  });

  group('genreTerbanyak', () {
    test('list kosong menghasilkan "Belum ada"', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('mengembalikan genre yang paling sering muncul', () {
      expect(genreTerbanyak(contoh), 'Drama');
    });

    test('jika seri, genre yang muncul lebih dulu yang dipilih', () {
      final seri = [filmUji('1', 'Comedy', 5), filmUji('2', 'Action', 5)];
      expect(genreTerbanyak(seri), 'Comedy');
    });
  });

  group('filterFavorit', () {
    test('mengambil rating >= minRating dan urut menurun', () {
      final hasil = filterFavorit(contoh, 7.0);
      expect(hasil.map((f) => f.rating), [9.0, 8.5, 7.0]);
    });

    test('mengembalikan list kosong jika tidak ada yang lolos', () {
      expect(filterFavorit(contoh, 9.5), isEmpty);
    });

    test('tidak mengubah urutan list asli', () {
      filterFavorit(contoh, 0);
      expect(contoh.map((f) => f.id), ['a', 'b', 'c', 'd']);
    });
  });
}
