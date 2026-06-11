import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/jamaah.dart';
import '../providers/jamaah_provider.dart';
import '../widgets/jamaah_form.dart';

class EditJamaahScreen extends ConsumerStatefulWidget {
  const EditJamaahScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<EditJamaahScreen> createState() => _EditJamaahScreenState();
}

class _EditJamaahScreenState extends ConsumerState<EditJamaahScreen> {
  bool _isLoading = false;

  Future<void> _simpan(Map<String, dynamic> data) async {
    setState(() => _isLoading = true);
    try {
      final jamaahList = ref.read(jamaahProvider).value ?? [];
      final existing = jamaahList.firstWhere((j) => j.id == widget.id);

      final updated = existing.copyWith(
        namaLengkap: data['namaLengkap'] as String,
        nik: data['nik'] as String,
        noHp: data['noHp'] as String,
        noPaspor: data['noPaspor'] as String,
        alamat: data['alamat'] as String,
        paket: data['paket'] as PaketJamaah,
        tanggalKeberangkatan: data['tanggalKeberangkatan'] as DateTime,
        statusPembayaran: data['statusPembayaran'] as StatusPembayaran,
        statusDokumen: data['statusDokumen'] as StatusDokumen,
      );

      await ref.read(jamaahProvider.notifier).edit(updated);

      if (mounted) {
        context.go('/jamaah/${widget.id}');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data jamaah berhasil diperbarui')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final jamaahAsync = ref.watch(jamaahProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Jamaah'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/jamaah/${widget.id}'),
        ),
      ),
      body: jamaahAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (e, _) => Center(
          child: Text(
            'Gagal memuat data',
            style: TextStyle(color: AppColors.error),
          ),
        ),
        data: (list) {
          final jamaah = list.where((j) => j.id == widget.id).firstOrNull;
          if (jamaah == null) {
            return const Center(child: Text('Jamaah tidak ditemukan'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: JamaahForm(
              initialData: jamaah,
              onSimpan: _simpan,
              isLoading: _isLoading,
            ),
          );
        },
      ),
    );
  }
}
