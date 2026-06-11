// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dashboardRepository)
const dashboardRepositoryProvider = DashboardRepositoryProvider._();

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
  const DashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<DashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRepository create(Ref ref) {
    return dashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRepository>(value),
    );
  }
}

String _$dashboardRepositoryHash() =>
    r'66937d6abe71dc19981cd5341cdd2b28df7fae1b';

@ProviderFor(dashboardStatistik)
const dashboardStatistikProvider = DashboardStatistikProvider._();

final class DashboardStatistikProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DashboardStatistic>>,
          List<DashboardStatistic>,
          FutureOr<List<DashboardStatistic>>
        >
    with
        $FutureModifier<List<DashboardStatistic>>,
        $FutureProvider<List<DashboardStatistic>> {
  const DashboardStatistikProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardStatistikProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardStatistikHash();

  @$internal
  @override
  $FutureProviderElement<List<DashboardStatistic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DashboardStatistic>> create(Ref ref) {
    return dashboardStatistik(ref);
  }
}

String _$dashboardStatistikHash() =>
    r'd800cbc31571e27c5da08e6a029d9b04a009bed7';

@ProviderFor(jamaahTerbaru)
const jamaahTerbaruProvider = JamaahTerbaruProvider._();

final class JamaahTerbaruProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JamaahTerbaru>>,
          List<JamaahTerbaru>,
          FutureOr<List<JamaahTerbaru>>
        >
    with
        $FutureModifier<List<JamaahTerbaru>>,
        $FutureProvider<List<JamaahTerbaru>> {
  const JamaahTerbaruProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jamaahTerbaruProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jamaahTerbaruHash();

  @$internal
  @override
  $FutureProviderElement<List<JamaahTerbaru>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<JamaahTerbaru>> create(Ref ref) {
    return jamaahTerbaru(ref);
  }
}

String _$jamaahTerbaruHash() => r'9d78c6e754587f2791ea69a51bb8907563e8b28e';
