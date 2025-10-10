// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'idiom_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(idiomRepository)
const idiomRepositoryProvider = IdiomRepositoryProvider._();

final class IdiomRepositoryProvider
    extends
        $FunctionalProvider<
          IdiomRepositoryImpl,
          IdiomRepositoryImpl,
          IdiomRepositoryImpl
        >
    with $Provider<IdiomRepositoryImpl> {
  const IdiomRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'idiomRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$idiomRepositoryHash();

  @$internal
  @override
  $ProviderElement<IdiomRepositoryImpl> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IdiomRepositoryImpl create(Ref ref) {
    return idiomRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IdiomRepositoryImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IdiomRepositoryImpl>(value),
    );
  }
}

String _$idiomRepositoryHash() => r'894087b4f767fdad23b06455341c31ee16346c9b';

@ProviderFor(IdiomsNotifier)
const idiomsProvider = IdiomsNotifierProvider._();

final class IdiomsNotifierProvider
    extends $AsyncNotifierProvider<IdiomsNotifier, List<Idiom>> {
  const IdiomsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'idiomsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$idiomsNotifierHash();

  @$internal
  @override
  IdiomsNotifier create() => IdiomsNotifier();
}

String _$idiomsNotifierHash() => r'5adb4824bdeb62cd73520d88eabdaa6460b62db7';

abstract class _$IdiomsNotifier extends $AsyncNotifier<List<Idiom>> {
  FutureOr<List<Idiom>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Idiom>>, List<Idiom>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Idiom>>, List<Idiom>>,
              AsyncValue<List<Idiom>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
