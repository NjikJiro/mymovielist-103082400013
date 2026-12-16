// Halaman kamera: preview kamera belakang, switch depan/belakang, capture,
// thumbnail 60x60, pratinjau di ModalBottomSheet, dan simpan sebagai poster.
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/navigasi.dart';
import '../utils/notifikasi.dart';

class KameraFilmPage extends StatefulWidget {
  const KameraFilmPage({super.key, required this.filmId});

  final String filmId;

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage>
    with WidgetsBindingObserver {
  final c = Get.find<FilmController>();

  // State tampilan disimpan sebagai Rx dan dibaca lewat Obx (tanpa setState).
  final _kamera = Rxn<CameraController>();
  final _fotoTerakhir = RxnString();
  final _pesanGagal = RxnString();
  final _sibuk = false.obs;

  List<CameraDescription> _daftarKamera = [];
  int _indexKamera = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _siapkanKamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _kamera.value?.dispose();
    super.dispose();
  }

  /// Lepas kamera saat aplikasi ke background, nyalakan lagi saat kembali.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final kamera = _kamera.value;
    if (kamera == null || !kamera.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      _kamera.value = null;
      kamera.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _nyalakan(_daftarKamera[_indexKamera]);
    }
  }

  Future<void> _siapkanKamera() async {
    try {
      _daftarKamera = await availableCameras();
    } on CameraException catch (e) {
      _pesanGagal.value = e.description ?? e.code;
      return;
    }
    if (_daftarKamera.isEmpty) {
      _pesanGagal.value = 'Perangkat ini tidak memiliki kamera.';
      return;
    }
    // Default: kamera belakang.
    final belakang = _daftarKamera.indexWhere(
      (k) => k.lensDirection == CameraLensDirection.back,
    );
    _indexKamera = belakang < 0 ? 0 : belakang;
    await _nyalakan(_daftarKamera[_indexKamera]);
  }

  Future<void> _nyalakan(CameraDescription deskripsi) async {
    // Controller lama dilepas dulu sebelum membuat yang baru.
    final lama = _kamera.value;
    _kamera.value = null;
    await lama?.dispose();

    final baru = CameraController(
      deskripsi,
      ResolutionPreset.high,
      enableAudio: false,
    );
    try {
      await baru.initialize();
      if (!mounted) {
        await baru.dispose();
        return;
      }
      _pesanGagal.value = null;
      _kamera.value = baru;
    } on CameraException catch (e) {
      await baru.dispose();
      _pesanGagal.value = e.code == 'CameraAccessDenied'
          ? 'Izin kamera ditolak. Aktifkan lewat Pengaturan aplikasi.'
          : (e.description ?? e.code);
    }
  }

  /// Bergantian depan <-> belakang tanpa restart aplikasi.
  Future<void> _gantiKamera() async {
    if (_sibuk.value) return;
    if (_daftarKamera.length < 2) {
      notifInfo('Kamera', 'Hanya ada satu kamera di perangkat ini.');
      return;
    }
    final arahSekarang = _daftarKamera[_indexKamera].lensDirection;
    final lawan = _daftarKamera.indexWhere(
      (k) => k.lensDirection != arahSekarang,
    );
    _indexKamera = lawan >= 0
        ? lawan
        : (_indexKamera + 1) % _daftarKamera.length;

    _sibuk.value = true;
    await _nyalakan(_daftarKamera[_indexKamera]);
    _sibuk.value = false;
  }

  Future<void> _ambilFoto() async {
    final kamera = _kamera.value;
    if (_sibuk.value ||
        kamera == null ||
        !kamera.value.isInitialized ||
        kamera.value.isTakingPicture) {
      return;
    }
    _sibuk.value = true;
    try {
      final file = await kamera.takePicture();
      _fotoTerakhir.value = file.path;
    } on CameraException catch (e) {
      notifError('Foto gagal diambil: ${e.description ?? e.code}');
    } finally {
      _sibuk.value = false;
    }
  }

  void _gunakanFoto(String path) {
    c.setPosterPath(widget.filmId, path);
    kembali(); // tutup bottom sheet
    kembali(); // kembali ke halaman Detail
    notifInfo('Poster Diperbarui', 'Foto dipakai sebagai poster film.');
  }

  void _bukaPratinjau() {
    final path = _fotoTerakhir.value;
    if (path == null) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _LembarPratinjau(
        path: path,
        onTutup: kembali,
        onGunakan: () => _gunakanFoto(path),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Kamera Poster'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Obx(_preview)),
          Positioned(top: 16, right: 16, child: Obx(_thumbnail)),
          Positioned(left: 0, right: 0, bottom: 28, child: _panelTombol()),
        ],
      ),
    );
  }

  Widget _preview() {
    final pesan = _pesanGagal.value;
    final kamera = _kamera.value;
    if (pesan != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.no_photography, color: Colors.white54, size: 56),
              const SizedBox(height: 12),
              Text(
                pesan,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }
    if (kamera == null || !kamera.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }
    return Center(child: CameraPreview(kamera));
  }

  Widget _thumbnail() {
    final path = _fotoTerakhir.value;
    if (path == null) return const SizedBox.shrink();
    return GestureDetector(
      onTap: _bukaPratinjau,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white, width: 2),
          image: DecorationImage(
            image: FileImage(File(path)),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _panelTombol() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const SizedBox(width: 56),
        Obx(
          () => InkWell(
            customBorder: const CircleBorder(),
            onTap: _ambilFoto,
            child: Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: Colors.white38, width: 6),
              ),
              child: _sibuk.value
                  ? const Padding(
                      padding: EdgeInsets.all(18),
                      child: CircularProgressIndicator(strokeWidth: 3),
                    )
                  : const Icon(Icons.camera, size: 34, color: Colors.black87),
            ),
          ),
        ),
        IconButton.filled(
          tooltip: 'Ganti kamera',
          iconSize: 26,
          style: IconButton.styleFrom(backgroundColor: Colors.white24),
          onPressed: _gantiKamera,
          icon: const Icon(Icons.flip_camera_android, color: Colors.white),
        ),
      ],
    );
  }
}

class _LembarPratinjau extends StatelessWidget {
  const _LembarPratinjau({
    required this.path,
    required this.onTutup,
    required this.onGunakan,
  });

  final String path;
  final VoidCallback onTutup;
  final VoidCallback onGunakan;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.6,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: InteractiveViewer(
                child: Image.file(File(path), fit: BoxFit.contain),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onTutup,
                  icon: const Icon(Icons.close),
                  label: const Text('Close'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onGunakan,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Gunakan Foto Ini'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
