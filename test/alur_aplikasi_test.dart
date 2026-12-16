// Widget test alur utama aplikasi pada layar kecil 360x640.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mymovielist/controllers/film_controller.dart';
import 'package:mymovielist/main.dart';

void main() {
  late FilmController c;

  setUp(() {
    Get.testMode = true;
    daftarkanController();
    c = Get.find<FilmController>();
  });

  tearDown(Get.reset);

  Future<void> jalankanApp(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MyMovieListApp());
    await tester.pumpAndSettle();
  }

  Future<void> keTab(WidgetTester tester, String label) async {
    await tester.tap(find.text(label).last);
    await tester.pumpAndSettle();
  }

  Future<void> bukaDialogTambah(WidgetTester tester) async {
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Mau tambah film?'), findsOneWidget);
    await tester.tap(find.text('TAMBAH'));
    await tester.pumpAndSettle();
  }

  /// Tunggu snackbar GetX hilang supaya tidak ada timer tersisa.
  Future<void> tungguSnackbar(WidgetTester tester) =>
      tester.pumpAndSettle(const Duration(seconds: 3));

  testWidgets('Beranda menampilkan statistik dari controller', (tester) async {
    await jalankanApp(tester);

    expect(find.text('Total Film'), findsOneWidget);
    expect(find.text('${c.totalFilm}'), findsOneWidget);
    expect(find.text(c.rataRating.toStringAsFixed(2)), findsOneWidget);
    expect(find.text('Film Terbaru'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('chip genre memfilter ListView secara reaktif', (tester) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');

    final chipHorror = find.widgetWithText(FilterChip, 'Horror');
    await tester.ensureVisible(chipHorror);
    await tester.pumpAndSettle();
    await tester.tap(chipHorror);
    await tester.pumpAndSettle();

    expect(c.filterGenre.value, 'Horror');
    expect(find.byType(Card), findsNWidgets(c.filmTampil.length));
    expect(c.filmTampil.every((f) => f.genre == 'Horror'), isTrue);
  });

  testWidgets('judul kosong menampilkan error inline dan tidak disimpan', (
    tester,
  ) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');
    final awal = c.daftarFilm.length;

    await bukaDialogTambah(tester);
    await tester.tap(find.text('SIMPAN'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(c.daftarFilm.length, awal);

    // BATAL tetap menutup dialog walau snackbar error sedang tampil.
    await tester.tap(find.text('BATAL'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Film'), findsNothing);
    await tungguSnackbar(tester);
  });

  testWidgets('form valid menambah film dan menutup dialog', (tester) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');
    final awal = c.daftarFilm.length;

    await bukaDialogTambah(tester);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul'),
      'Laskar Pelangi',
    );
    await tester.tap(find.text('SIMPAN'));
    await tester.pumpAndSettle();

    expect(c.daftarFilm.length, awal + 1);
    expect(c.daftarFilm.last.judul, 'Laskar Pelangi');
    expect(find.text('Tambah Film'), findsNothing);
    await tungguSnackbar(tester);
  });

  testWidgets('tap membuka Detail, edit memperbarui data', (tester) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');
    final film = c.filmTampil.first;

    await tester.tap(find.text(film.judul));
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(find.text('Catatan'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, film.judul), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, film.judul),
      'Judul Baru',
    );
    await tester.tap(find.text('PERBARUI'));
    await tester.pumpAndSettle();

    expect(c.cariFilm(film.id)!.judul, 'Judul Baru');
    expect(find.text('Judul Baru'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tungguSnackbar(tester);
  });

  testWidgets('long-press membuka halaman Edit yang ter-prefill', (
    tester,
  ) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');
    final film = c.filmTampil.first;

    await tester.longPress(find.text(film.judul));
    await tester.pumpAndSettle();

    expect(find.text('Edit Film'), findsOneWidget);
    expect(find.text('PERBARUI'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, film.judul), findsOneWidget);
  });

  testWidgets('double-tap menampilkan konfirmasi lalu menghapus', (
    tester,
  ) async {
    await jalankanApp(tester);
    await keTab(tester, 'Daftar Film');
    final film = c.filmTampil.first;
    final awal = c.daftarFilm.length;

    await tester.tap(find.text(film.judul));
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tap(find.text(film.judul));
    await tester.pumpAndSettle();

    expect(find.text('Hapus film ${film.judul}?'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(c.daftarFilm.length, awal - 1);
    expect(c.cariFilm(film.id), isNull);
    await tungguSnackbar(tester);
  });

  testWidgets('tab Profil punya 4 field dan state tab tetap terjaga', (
    tester,
  ) async {
    await jalankanApp(tester);
    await keTab(tester, 'Profil');

    for (final label in ['Nama Lengkap', 'NIM', 'Kelas', 'Email']) {
      expect(find.widgetWithText(TextFormField, label), findsOneWidget);
    }
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Lengkap'),
      'Budi Santoso',
    );

    await keTab(tester, 'Beranda');
    await keTab(tester, 'Profil');
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
