import 'package:flutter/material.dart';

class DashboardStatistic {
  const DashboardStatistic({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
}

class JamaahTerbaru {
  const JamaahTerbaru({
    required this.nama,
    required this.paket,
    required this.statusPembayaran,
  });

  final String nama;
  final String paket;
  final String statusPembayaran;
}
