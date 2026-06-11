import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../jamaah/data/repositories/jamaah_repository.dart';
import '../../../jamaah/domain/entities/jamaah.dart';

part 'jamaah_provider.g.dart';

// ---------------------------------------------------------------------------
// Repository — singleton agar data in-memory persisten selama sesi
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
JamaahRepository jamaahRepository(Ref ref) => JamaahRepository();

// ---------------------------------------------------------------------------
// Daftar jamaah notifier
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
class JamaahNotifier extends _$JamaahNotifier {
  @override
  Future<List<Jamaah>> build() async {
    final repo = ref.watch(jamaahRepositoryProvider);
    return repo.getAll();
  }

  Future<void> tambah(Jamaah jamaah) async {
    final repo = ref.read(jamaahRepositoryProvider);
    await repo.tambah(jamaah);
    ref.invalidateSelf();
    await future;
  }

  Future<void> edit(Jamaah jamaah) async {
    final repo = ref.read(jamaahRepositoryProvider);
    await repo.edit(jamaah);
    ref.invalidateSelf();
    await future;
  }

  Future<void> hapus(String id) async {
    final repo = ref.read(jamaahRepositoryProvider);
    await repo.hapus(id);
    ref.invalidateSelf();
    await future;
  }

  String generateId() => ref.read(jamaahRepositoryProvider).generateId();
}
