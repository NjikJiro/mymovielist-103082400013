// Chip reusable untuk filter genre dan pilihan urutan; warna berubah saat aktif.
import 'package:flutter/material.dart';

class ChipFilter extends StatelessWidget {
  const ChipFilter({
    super.key,
    required this.label,
    required this.aktif,
    required this.onTap,
    this.warna,
    this.ikon,
  });

  final String label;
  final bool aktif;
  final VoidCallback onTap;
  final Color? warna;
  final IconData? ikon;

  @override
  Widget build(BuildContext context) {
    final warnaAktif = warna ?? Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: aktif,
        showCheckmark: false,
        onSelected: (_) => onTap(),
        avatar: ikon == null
            ? null
            : Icon(ikon, size: 18, color: aktif ? Colors.white : warnaAktif),
        selectedColor: warnaAktif,
        side: BorderSide(color: warnaAktif.withValues(alpha: aktif ? 1 : 0.5)),
        labelStyle: TextStyle(
          color: aktif ? Colors.white : null,
          fontWeight: aktif ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}
