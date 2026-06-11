import '../../../../core/constants/mock_data.dart';
import '../../domain/entities/jamaah.dart';
import '../models/jamaah_model.dart';

class JamaahRepository {
  JamaahRepository() {
    _data = MockData.daftarJamaah
        .map((e) => JamaahModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  late List<JamaahModel> _data;

  Future<List<Jamaah>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _data.map((m) => m.toEntity()).toList();
  }

  Future<Jamaah> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final model = _data.firstWhere((m) => m.id == id);
    return model.toEntity();
  }

  Future<void> tambah(Jamaah jamaah) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _data.add(jamaah.toModel());
  }

  Future<void> edit(Jamaah jamaah) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _data.indexWhere((m) => m.id == jamaah.id);
    if (index != -1) {
      _data[index] = jamaah.toModel();
    }
  }

  Future<void> hapus(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _data.removeWhere((m) => m.id == id);
  }

  String generateId() =>
      'JM${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
}
