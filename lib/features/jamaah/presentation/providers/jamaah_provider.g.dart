// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jamaah_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(jamaahRepository)
const jamaahRepositoryProvider = JamaahRepositoryProvider._();

final class JamaahRepositoryProvider
    extends
        $FunctionalProvider<
          JamaahRepository,
          JamaahRepository,
          JamaahRepository
        >
    with $Provider<JamaahRepository> {
  const JamaahRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jamaahRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jamaahRepositoryHash();

  @$internal
  @override
  $ProviderElement<JamaahRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  JamaahRepository create(Ref ref) {
    return jamaahRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JamaahRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JamaahRepository>(value),
    );
  }
}

String _$jamaahRepositoryHash() => r'16a68058e12368c1750778fa2b3045fb8512e176';

@ProviderFor(JamaahNotifier)
const jamaahProvider = JamaahNotifierProvider._();

final class JamaahNotifierProvider
    extends $AsyncNotifierProvider<JamaahNotifier, List<Jamaah>> {
  const JamaahNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jamaahProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jamaahNotifierHash();

  @$internal
  @override
  JamaahNotifier create() => JamaahNotifier();
}

String _$jamaahNotifierHash() => r'd1aba3a6415757c87d136906ccde4a8d90b60af2';

abstract class _$JamaahNotifier extends $AsyncNotifier<List<Jamaah>> {
  FutureOr<List<Jamaah>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Jamaah>>, List<Jamaah>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Jamaah>>, List<Jamaah>>,
              AsyncValue<List<Jamaah>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
