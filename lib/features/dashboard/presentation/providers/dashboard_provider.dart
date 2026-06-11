import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../dashboard/data/repositories/dashboard_repository.dart';
import '../../../dashboard/domain/entities/dashboard_statistic.dart';

part 'dashboard_provider.g.dart';

// ---------------------------------------------------------------------------
// Repository provider
// ---------------------------------------------------------------------------
@riverpod
DashboardRepository dashboardRepository(Ref ref) {
  return const DashboardRepository();
}

// ---------------------------------------------------------------------------
// Statistik provider
// ---------------------------------------------------------------------------
@riverpod
Future<List<DashboardStatistic>> dashboardStatistik(Ref ref) async {
  final repo = ref.watch(dashboardRepositoryProvider);
  return repo.getStatistik();
}

// ---------------------------------------------------------------------------
// Jamaah terbaru provider
// ---------------------------------------------------------------------------
@riverpod
Future<List<JamaahTerbaru>> jamaahTerbaru(Ref ref) async {
  final repo = ref.watch(dashboardRepositoryProvider);
  return repo.getJamaahTerbaru();
}
