import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/jamaah.dart';
import '../providers/jamaah_provider.dart';
import '../widgets/jamaah_form.dart';

class TambahJamaahScreen extends ConsumerStatefulWidget {
  const TambahJamaahScreen({super.key});

  @override
  ConsumerState<TambahJamaahScreen> createState() => _TambahJamaahScreenState();
}

class _TambahJamaahScreenState extends ConsumerState<TambahJamaahScreen> {
  bool _isLoading = false;

  Future<void> _simpan(Map<String, dynamic> data) async {
    setState(() => _isLoading = true);
    try {
      final id = ref.read(jamaahProvider.notifier).generateId();
      final jamaah = Jamaah(
        id: id,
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
      await ref.read(jamaahProvider.notifier).tambah(jamaah);

      if (mounted) {
        context.go(RoutePaths.jamaahList);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Jamaah berhasil ditambahkan')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Tambah Jamaah'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RoutePaths.jamaahList),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: JamaahForm(onSimpan: _simpan, isLoading: _isLoading),
      ),
    );
  }
}
