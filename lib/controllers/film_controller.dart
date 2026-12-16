// Controller GetX pusat data film: CRUD, filter genre, pencarian, dan urutan.
import 'package:get/get.dart';

import '../models/film.dart';
import '../utils/statistik.dart';

enum Urutan { tanggal, rating, judul }

class FilmController extends GetxController {
  var daftarFilm = <Film>[].obs;
  var filterGenre = "".obs;
  var kataKunci = "".obs;
  var urutan = Urutan.tanggal.obs;
  var urutNaik = false.obs;

  @override
  void onInit() {
    super.onInit();
    daftarFilm.assignAll(_filmAwal());
  }

  // ---------- Data turunan (dibaca di dalam Obx) ----------

  /// Film yang tampil di tab Daftar Film setelah filter, cari, dan urut.
  List<Film> get filmTampil {
    final kunci = kataKunci.value.trim().toLowerCase();
    final hasil = daftarFilm
        .where((f) => filterGenre.value.isEmpty || f.genre == filterGenre.value)
        .where((f) => kunci.isEmpty || f.judul.toLowerCase().contains(kunci))
        .toList();
    hasil.sort(_pembanding);
    return hasil;
  }

  /// Maksimal 3 film dengan tanggal tonton paling baru.
  List<Film> get filmTerbaru {
    final salinan = daftarFilm.toList()
      ..sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return salinan.take(3).toList();
  }

  int get totalFilm => daftarFilm.length;
  double get rataRating => hitungRataRating(daftarFilm);
  String get genreTop => genreTerbanyak(daftarFilm);
  List<Film> get favorit => filterFavorit(daftarFilm, 8.0);

  Film? cariFilm(String id) => daftarFilm.firstWhereOrNull((f) => f.id == id);

  String buatId() => 'film-${DateTime.now().microsecondsSinceEpoch}';

  // ---------- CRUD ----------

  void tambahFilm(Film film) => daftarFilm.add(film);

  void updateFilm(Film film) {
    final index = daftarFilm.indexWhere((f) => f.id == film.id);
    if (index >= 0) daftarFilm[index] = film;
  }

  void hapusFilm(String id) => daftarFilm.removeWhere((f) => f.id == id);

  void setPosterPath(String id, String path) {
    final film = cariFilm(id);
    if (film != null) updateFilm(film.salinDengan(posterPath: path));
  }

  // ---------- Filter, cari, urut ----------

  /// Tap chip yang sama dua kali mengembalikan filter ke "Semua".
  void gantiFilter(String genre) {
    filterGenre.value = filterGenre.value == genre ? "" : genre;
  }

  void cari(String teks) => kataKunci.value = teks;

  /// Pilih kriteria baru, atau balik arah jika kriteria yang sama dipilih lagi.
  void gantiUrutan(Urutan kriteria) {
    if (urutan.value == kriteria) {
      urutNaik.value = !urutNaik.value;
      return;
    }
    urutan.value = kriteria;
    urutNaik.value = kriteria == Urutan.judul;
  }

  int _pembanding(Film a, Film b) {
    final int hasil;
    switch (urutan.value) {
      case Urutan.tanggal:
        hasil = a.tglTonton.compareTo(b.tglTonton);
      case Urutan.rating:
        hasil = a.rating.compareTo(b.rating);
      case Urutan.judul:
        hasil = a.judul.toLowerCase().compareTo(b.judul.toLowerCase());
    }
    return urutNaik.value ? hasil : -hasil;
  }

  List<Film> _filmAwal() => [
    Film(
      id: 'awal-1',
      judul: 'Dune: Part Two',
      genre: 'Sci-Fi',
      rating: 9.0,
      tglTonton: DateTime(2026, 11, 28),
      catatan: 'Visual gurun dan scoring Hans Zimmer luar biasa.',
    ),
    Film(
      id: 'awal-2',
      judul: 'Miracle in Cell No. 7',
      genre: 'Drama',
      rating: 8.5,
      tglTonton: DateTime(2026, 10, 3),
      catatan: 'Siapkan tisu, endingnya bikin nangis.',
    ),
    Film(
      id: 'awal-3',
      judul: 'John Wick: Chapter 4',
      genre: 'Action',
      rating: 8.0,
      tglTonton: DateTime(2026, 12, 6),
      catatan: 'Adegan tangga di Paris paling ikonik.',
    ),
    Film(
      id: 'awal-4',
      judul: 'Siksa Kubur',
      genre: 'Horror',
      rating: 7.0,
      tglTonton: DateTime(2026, 9, 21),
      catatan: 'Lebih banyak drama keluarga daripada jumpscare.',
    ),
    Film(
      id: 'awal-5',
      judul: 'Kang Mak',
      genre: 'Comedy',
      rating: 7.5,
      tglTonton: DateTime(2026, 11, 10),
      catatan: 'Lucu, ditonton bareng teman satu kos.',
    ),
  ];
}
