// Helper navigasi GetX.
import 'package:get/get.dart';

/// Menutup dialog / bottom sheet / halaman teratas.
///
/// Di GetX 4.7, Get.back() hanya menutup snackbar jika ada snackbar yang
/// sedang tampil, sehingga dialog tidak ikut tertutup. closeAllSnackbars()
/// juga butuh waktu animasi sebelum status snackbar berubah. Karena itu saat
/// snackbar terbuka dipakai Get.close(1), yang langsung menutup satu route.
void kembali() {
  if (Get.isSnackbarOpen) {
    Get.closeAllSnackbars();
    Get.close(1);
  } else {
    Get.back();
  }
}
