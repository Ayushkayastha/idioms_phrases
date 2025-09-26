// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favourites_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(favoritesList)
const favoritesListProvider = FavoritesListProvider._();

final class FavoritesListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          Stream<List<String>>
        >
    with $FutureModifier<List<String>>, $StreamProvider<List<String>> {
  const FavoritesListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesListHash();

  @$internal
  @override
  $StreamProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<String>> create(Ref ref) {
    return favoritesList(ref);
  }
}

String _$favoritesListHash() => r'432d7027793fd6eca13d5f2381b9d7af659d1e4e';

@ProviderFor(toggleFavorite)
const toggleFavoriteProvider = ToggleFavoriteFamily._();

final class ToggleFavoriteProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  const ToggleFavoriteProvider._({
    required ToggleFavoriteFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'toggleFavoriteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$toggleFavoriteHash();

  @override
  String toString() {
    return r'toggleFavoriteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as String;
    return toggleFavorite(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ToggleFavoriteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$toggleFavoriteHash() => r'a3a4445cd9bbd0590a19c2ab51da0dec3bd17712';

final class ToggleFavoriteFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, String> {
  const ToggleFavoriteFamily._()
    : super(
        retry: null,
        name: r'toggleFavoriteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ToggleFavoriteProvider call(String idiom) =>
      ToggleFavoriteProvider._(argument: idiom, from: this);

  @override
  String toString() => r'toggleFavoriteProvider';
}

@ProviderFor(isFavorite)
const isFavoriteProvider = IsFavoriteFamily._();

final class IsFavoriteProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  const IsFavoriteProvider._({
    required IsFavoriteFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'isFavoriteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$isFavoriteHash();

  @override
  String toString() {
    return r'isFavoriteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as String;
    return isFavorite(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is IsFavoriteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$isFavoriteHash() => r'9c4ed2cc6f9431cfa44892a96e372f0ffd60d943';

final class IsFavoriteFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, String> {
  const IsFavoriteFamily._()
    : super(
        retry: null,
        name: r'isFavoriteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  IsFavoriteProvider call(String idiom) =>
      IsFavoriteProvider._(argument: idiom, from: this);

  @override
  String toString() => r'isFavoriteProvider';
}
