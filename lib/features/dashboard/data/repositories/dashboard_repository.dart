import 'package:flutter/material.dart';
import '../../../../core/constants/mock_data.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/dashboard_statistic.dart';

class DashboardRepository {
  const DashboardRepository();

  Future<List<DashboardStatistic>> getStatistik() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const [
      DashboardStatistic(
        label: 'Total Jamaah',
        value: MockData.totalJamaah,
        icon: Icons.people,
        color: AppColors.primary,
      ),
      DashboardStatistic(
        label: 'Jamaah Aktif',
        value: MockData.jamaahAktif,
        icon: Icons.check_circle,
        color: AppColors.success,
      ),
      DashboardStatistic(
        label: 'Dokumen Pending',
        value: MockData.dokumenPending,
        icon: Icons.description,
        color: AppColors.warning,
      ),
      DashboardStatistic(
        label: 'Pembayaran Pending',
        value: MockData.pembayaranPending,
        icon: Icons.payment,
        color: AppColors.error,
      ),
    ];
  }

  Future<List<JamaahTerbaru>> getJamaahTerbaru() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return MockData.jamaahTerbaru
        .map(
          (e) => JamaahTerbaru(
            nama: e['nama']!,
            paket: e['paket']!,
            statusPembayaran: e['statusPembayaran']!,
          ),
        )
        .toList();
  }
}
