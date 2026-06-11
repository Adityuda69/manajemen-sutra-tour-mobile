import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/jamaah.dart';

class JamaahForm extends StatefulWidget {
  const JamaahForm({
    super.key,
    this.initialData,
    required this.onSimpan,
    required this.isLoading,
  });

  final Jamaah? initialData;
  final Future<void> Function(Map<String, dynamic> data) onSimpan;
  final bool isLoading;

  @override
  State<JamaahForm> createState() => _JamaahFormState();
}

class _JamaahFormState extends State<JamaahForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _namaCtrl;
  late final TextEditingController _nikCtrl;
  late final TextEditingController _noHpCtrl;
  late final TextEditingController _noPasporCtrl;
  late final TextEditingController _alamatCtrl;

  PaketJamaah _paket = PaketJamaah.umrah;
  StatusPembayaran _statusPembayaran = StatusPembayaran.belumBayar;
  StatusDokumen _statusDokumen = StatusDokumen.kurang;
  DateTime _tanggalKeberangkatan = DateTime.now().add(const Duration(days: 30));

  @override
  void initState() {
    super.initState();
    final d = widget.initialData;
    _namaCtrl = TextEditingController(text: d?.namaLengkap ?? '');
    _nikCtrl = TextEditingController(text: d?.nik ?? '');
    _noHpCtrl = TextEditingController(text: d?.noHp ?? '');
    _noPasporCtrl = TextEditingController(text: d?.noPaspor ?? '');
    _alamatCtrl = TextEditingController(text: d?.alamat ?? '');
    if (d != null) {
      _paket = d.paket;
      _statusPembayaran = d.statusPembayaran;
      _statusDokumen = d.statusDokumen;
      _tanggalKeberangkatan = d.tanggalKeberangkatan;
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nikCtrl.dispose();
    _noHpCtrl.dispose();
    _noPasporCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalKeberangkatan,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(
            context,
          ).colorScheme.copyWith(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _tanggalKeberangkatan = picked);
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSimpan({
        'namaLengkap': _namaCtrl.text.trim(),
        'nik': _nikCtrl.text.trim(),
        'noHp': _noHpCtrl.text.trim(),
        'noPaspor': _noPasporCtrl.text.trim(),
        'alamat': _alamatCtrl.text.trim(),
        'paket': _paket,
        'tanggalKeberangkatan': _tanggalKeberangkatan,
        'statusPembayaran': _statusPembayaran,
        'statusDokumen': _statusDokumen,
      });
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(labelText: label),
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null,
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T value,
    required List<T> items,
    required String Function(T) itemLabel,
    required void Function(T?) onChanged,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(labelText: label),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(itemLabel(e))))
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? '$label wajib dipilih' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tanggalFormatted =
        '${_tanggalKeberangkatan.day.toString().padLeft(2, '0')}'
        '/${_tanggalKeberangkatan.month.toString().padLeft(2, '0')}'
        '/${_tanggalKeberangkatan.year}';

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTextField(controller: _namaCtrl, label: 'Nama Lengkap'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(
            controller: _nikCtrl,
            label: 'NIK',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(
            controller: _noHpCtrl,
            label: 'No. HP',
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(controller: _noPasporCtrl, label: 'No. Paspor'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(
            controller: _alamatCtrl,
            label: 'Alamat',
            maxLines: 2,
          ),
          const SizedBox(height: AppSpacing.md),

          // Paket
          _buildDropdown<PaketJamaah>(
            label: 'Paket',
            value: _paket,
            items: PaketJamaah.values,
            itemLabel: (e) => e.label,
            onChanged: (v) => setState(() => _paket = v!),
          ),
          const SizedBox(height: AppSpacing.md),

          // Tanggal keberangkatan
          InkWell(
            onTap: _pilihTanggal,
            borderRadius: BorderRadius.circular(8),
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Tanggal Keberangkatan',
                suffixIcon: Icon(Icons.calendar_today_outlined),
              ),
              child: Text(tanggalFormatted, style: AppTextStyles.bodyLarge),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Status Pembayaran
          _buildDropdown<StatusPembayaran>(
            label: 'Status Pembayaran',
            value: _statusPembayaran,
            items: StatusPembayaran.values,
            itemLabel: (e) => e.label,
            onChanged: (v) => setState(() => _statusPembayaran = v!),
          ),
          const SizedBox(height: AppSpacing.md),

          // Status Dokumen
          _buildDropdown<StatusDokumen>(
            label: 'Status Dokumen',
            value: _statusDokumen,
            items: StatusDokumen.values,
            itemLabel: (e) => e.label,
            onChanged: (v) => setState(() => _statusDokumen = v!),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Tombol simpan
          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: widget.isLoading ? null : _submit,
              child: widget.isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.surface,
                        ),
                      ),
                    )
                  : Text(
                      'Simpan',
                      style: AppTextStyles.label.copyWith(
                        fontSize: 15,
                        color: AppColors.surface,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
