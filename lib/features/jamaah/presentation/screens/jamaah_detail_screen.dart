import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/jamaah.dart';
import '../providers/jamaah_provider.dart';
import '../widgets/status_badge.dart';

class JamaahDetailScreen extends ConsumerWidget {
  const JamaahDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final isAdmin = authState.value?.role == 'admin';

    final jamaahAsync = ref.watch(jamaahProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detail Jamaah'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/jamaah'),
        ),
        actions: [
          if (isAdmin)
            jamaahAsync.when(
              data: (list) {
                final jamaah = list.where((j) => j.id == id).firstOrNull;
                if (jamaah == null) return const SizedBox.shrink();
                return IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Edit',
                  onPressed: () => context.go('/jamaah/$id/edit'),
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, _) => const SizedBox.shrink(),
            ),
        ],
      ),
      body: jamaahAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (e, _) => Center(
          child: Text(
            'Gagal memuat data',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.error),
          ),
        ),
        data: (list) {
          final jamaah = list.where((j) => j.id == id).firstOrNull;
          if (jamaah == null) {
            return Center(
              child: Text(
                'Jamaah tidak ditemukan',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textMedium,
                ),
              ),
            );
          }

          final tanggal =
              '${jamaah.tanggalKeberangkatan.day.toString().padLeft(2, '0')}'
              '/${jamaah.tanggalKeberangkatan.month.toString().padLeft(2, '0')}'
              '/${jamaah.tanggalKeberangkatan.year}';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.12,
                          ),
                          child: Text(
                            jamaah.namaLengkap[0].toUpperCase(),
                            style: AppTextStyles.heading2.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                jamaah.namaLengkap,
                                style: AppTextStyles.heading3,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                jamaah.paket.label,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Info fields
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      children: [
                        _InfoRow(label: 'NIK', value: jamaah.nik),
                        _InfoRow(label: 'No. HP', value: jamaah.noHp),
                        _InfoRow(label: 'No. Paspor', value: jamaah.noPaspor),
                        _InfoRow(label: 'Alamat', value: jamaah.alamat),
                        _InfoRow(label: 'Tgl. Keberangkatan', value: tanggal),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Status card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Status Pembayaran',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textMedium,
                              ),
                            ),
                            StatusBadge(label: jamaah.statusPembayaran.label),
                          ],
                        ),
                        const Divider(height: AppSpacing.lg),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Status Dokumen',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textMedium,
                              ),
                            ),
                            StatusBadge(label: jamaah.statusDokumen.label),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                if (isAdmin) ...[
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => context.go('/jamaah/$id/edit'),
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(
                        'Edit Data Jamaah',
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.surface,
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textMedium,
              ),
            ),
          ),
          Expanded(child: Text(value, style: AppTextStyles.bodyMedium)),
        ],
      ),
    );
  }
}
