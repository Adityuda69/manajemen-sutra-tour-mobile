import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/jamaah_provider.dart';
import '../providers/search_provider.dart';
import '../widgets/jamaah_card.dart';
import '../widgets/jamaah_search_bar.dart';

class JamaahListScreen extends ConsumerWidget {
  const JamaahListScreen({super.key});

  Future<bool> _konfirmasiHapus(BuildContext context, String nama) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text('Hapus Jamaah', style: AppTextStyles.heading3),
            content: Text(
              'Hapus "$nama" dari daftar?',
              style: AppTextStyles.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Batal'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  'Hapus',
                  style: AppTextStyles.label.copyWith(color: AppColors.error),
                ),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final isAdmin = authState.value?.role == 'admin';

    final filteredAsync = ref.watch(filteredJamaahProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Daftar Jamaah'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RoutePaths.dashboard),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          const Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: JamaahSearchBar(),
          ),

          // List
          Expanded(
            child: filteredAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (e, _) => Center(
                child: Text(
                  'Gagal memuat data',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
              data: (list) {
                if (list.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 64,
                          color: AppColors.textLight,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Tidak ada jamaah ditemukan',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async => ref.invalidate(jamaahProvider),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(
                      top: AppSpacing.xs,
                      bottom: AppSpacing.xxl,
                    ),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final jamaah = list[index];

                      if (!isAdmin) {
                        return JamaahCard(
                          jamaah: jamaah,
                          onTap: () => context.go('/jamaah/${jamaah.id}'),
                        );
                      }

                      return Dismissible(
                        key: ValueKey(jamaah.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) =>
                            _konfirmasiHapus(context, jamaah.namaLengkap),
                        onDismissed: (_) {
                          ref
                              .read(jamaahProvider.notifier)
                              .hapus(jamaah.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${jamaah.namaLengkap} dihapus'),
                            ),
                          );
                        },
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: AppSpacing.lg),
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.error,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.delete_outline,
                            color: AppColors.surface,
                          ),
                        ),
                        child: JamaahCard(
                          jamaah: jamaah,
                          onTap: () => context.go('/jamaah/${jamaah.id}'),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              onPressed: () => context.go(RoutePaths.tambahJamaah),
              tooltip: 'Tambah Jamaah',
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: _BottomNav(currentIndex: 1),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (index == currentIndex) return;
        switch (index) {
          case 0:
            context.go(RoutePaths.dashboard);
          case 1:
            context.go(RoutePaths.jamaahList);
          case 2:
            context.go(RoutePaths.settings);
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_outline),
          activeIcon: Icon(Icons.people),
          label: 'Jamaah',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          activeIcon: Icon(Icons.settings),
          label: 'Pengaturan',
        ),
      ],
    );
  }
}
