// Kerangka utama: Bottom Navigation 3 tab dengan IndexedStack agar state tab tetap terjaga.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'beranda_page.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _tabAktif = 0.obs;

  static const _halaman = [BerandaPage(), FilmListPage(), ProfilPage()];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final aktif = _tabAktif.value;
      return Scaffold(
        body: IndexedStack(
          index: aktif,
          children: [
            // HeroMode: hanya tab yang terlihat yang ikut animasi Hero,
            // supaya tag poster tidak bentrok dengan tab yang tersembunyi.
            for (var i = 0; i < _halaman.length; i++)
              HeroMode(enabled: i == aktif, child: _halaman[i]),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: aktif,
          onTap: (i) => _tabAktif.value = i,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.video_library_outlined),
              activeIcon: Icon(Icons.video_library),
              label: 'Daftar Film',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              activeIcon: Icon(Icons.account_circle),
              label: 'Profil',
            ),
          ],
        ),
      );
    });
  }
}
