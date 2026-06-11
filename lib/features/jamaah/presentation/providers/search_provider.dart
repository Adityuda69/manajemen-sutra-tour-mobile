import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../jamaah/domain/entities/jamaah.dart';
import 'jamaah_provider.dart';

part 'search_provider.g.dart';

// ---------------------------------------------------------------------------
// Query pencarian
// ---------------------------------------------------------------------------
@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query;

  void clear() => state = '';
}

// ---------------------------------------------------------------------------
// Hasil pencarian — filter dari daftar jamaah
// ---------------------------------------------------------------------------
@riverpod
AsyncValue<List<Jamaah>> filteredJamaah(Ref ref) {
  final jamaahAsync = ref.watch(jamaahProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();

  return jamaahAsync.whenData((list) {
    if (query.isEmpty) return list;
    return list.where((j) {
      return j.namaLengkap.toLowerCase().contains(query) ||
          j.nik.contains(query);
    }).toList();
  });
}
