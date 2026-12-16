// Titik masuk aplikasi MyMovieList: daftarkan controller lalu jalankan GetMaterialApp.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/film_controller.dart';
import 'controllers/profil_controller.dart';
import 'pages/home_page.dart';
import 'utils/tema.dart';

void main() {
  daftarkanController();
  runApp(const MyMovieListApp());
}

/// Dependency injection: satu instance controller dipakai bersama semua halaman.
void daftarkanController() {
  Get.put(FilmController());
  Get.put(ProfilController());
}

class MyMovieListApp extends StatelessWidget {
  const MyMovieListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MyMovieList',
      debugShowCheckedModeBanner: false,
      theme: TemaAplikasi.terang,
      darkTheme: TemaAplikasi.gelap,
      themeMode: ThemeMode.light,
      home: const HomePage(),
    );
  }
}
