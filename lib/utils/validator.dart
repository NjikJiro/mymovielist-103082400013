// Kumpulan validator form yang dipakai ulang di dialog, edit, dan profil.
String? validasiJudul(String? input) {
  final judul = (input ?? '').trim();
  if (judul.isEmpty) return 'Judul wajib diisi';
  if (judul.length < 2) return 'Judul minimal 2 karakter';
  return null;
}

String? validasiWajib(String? input, String namaField) {
  if ((input ?? '').trim().isEmpty) return '$namaField tidak boleh kosong';
  return null;
}

String? validasiEmail(String? input) {
  final kosong = validasiWajib(input, 'Email');
  if (kosong != null) return kosong;
  final polaEmail = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  return polaEmail.hasMatch(input!.trim()) ? null : 'Format email tidak valid';
}
