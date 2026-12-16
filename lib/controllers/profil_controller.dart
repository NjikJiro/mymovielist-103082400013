// Controller GetX untuk biodata pengguna dan pengaturan mode gelap.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilController extends GetxController {
  var nama = "".obs;
  var nim = "".obs;
  var kelas = "".obs;
  var email = "".obs;
  var modeGelap = false.obs;

  /// Nama panggilan untuk sapaan di Beranda (kata pertama nama lengkap).
  String get namaPanggilan {
    final lengkap = nama.value.trim();
    return lengkap.isEmpty ? 'Sinefil' : lengkap.split(RegExp(r'\s+')).first;
  }

  void simpanBiodata({
    required String nama,
    required String nim,
    required String kelas,
    required String email,
  }) {
    this.nama.value = nama.trim();
    this.nim.value = nim.trim();
    this.kelas.value = kelas.trim();
    this.email.value = email.trim();
  }

  void aturModeGelap(bool aktif) {
    modeGelap.value = aktif;
    Get.changeThemeMode(aktif ? ThemeMode.dark : ThemeMode.light);
  }
}
