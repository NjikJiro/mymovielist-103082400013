// Tab Profil: form biodata 4 TextField dengan icon prefix, tombol Simpan,
// dan toggle mode gelap (GetX).
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profil_controller.dart';
import '../utils/notifikasi.dart';
import '../utils/validator.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final p = Get.find<ProfilController>();
  final _kunciForm = GlobalKey<FormState>();
  late final _nama = TextEditingController(text: p.nama.value);
  late final _nim = TextEditingController(text: p.nim.value);
  late final _kelas = TextEditingController(text: p.kelas.value);
  late final _email = TextEditingController(text: p.email.value);

  @override
  void dispose() {
    for (final input in [_nama, _nim, _kelas, _email]) {
      input.dispose();
    }
    super.dispose();
  }

  void _simpan() {
    if (!(_kunciForm.currentState?.validate() ?? false)) {
      notifError('Biodata belum lengkap atau email tidak valid.');
      return;
    }
    p.simpanBiodata(
      nama: _nama.text,
      nim: _nim.text,
      kelas: _kelas.text,
      email: _email.text,
    );
    FocusScope.of(context).unfocus();
    notifInfo('Profil Tersimpan', 'Biodata berhasil disimpan.');
  }

  Widget _isian(
    TextEditingController input,
    String label,
    IconData ikon,
    String? Function(String?) validator, {
    TextInputType tipe = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: input,
        keyboardType: tipe,
        validator: validator,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(ikon)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _kunciForm,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Obx(
                () => Column(
                  children: [
                    CircleAvatar(
                      radius: 42,
                      backgroundColor: skema.primaryContainer,
                      child: Text(
                        p.namaPanggilan[0].toUpperCase(),
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: skema.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      p.nama.value.isEmpty ? 'Lengkapi biodata' : p.nama.value,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _isian(
                _nama,
                'Nama Lengkap',
                Icons.person,
                (v) => validasiWajib(v, 'Nama Lengkap'),
              ),
              _isian(
                _nim,
                'NIM',
                Icons.badge,
                (v) => validasiWajib(v, 'NIM'),
                tipe: TextInputType.number,
              ),
              _isian(
                _kelas,
                'Kelas',
                Icons.school,
                (v) => validasiWajib(v, 'Kelas'),
              ),
              _isian(
                _email,
                'Email',
                Icons.email,
                validasiEmail,
                tipe: TextInputType.emailAddress,
              ),
              const SizedBox(height: 4),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save_alt),
                label: const Text('Simpan'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Obx(
                  () => SwitchListTile(
                    secondary: Icon(
                      p.modeGelap.value
                          ? Icons.nightlight_round
                          : Icons.wb_sunny_outlined,
                    ),
                    title: const Text('Mode Gelap'),
                    subtitle: const Text('Ubah tampilan terang / gelap'),
                    value: p.modeGelap.value,
                    onChanged: p.aturModeGelap,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
