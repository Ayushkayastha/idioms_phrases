// lib/features/idioms/presentation/providers/favorites_providers.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/datasources/favorites_local_data_source.dart';
part 'favourites_provider.g.dart';

final favoritesLocalDataSource = FavoritesLocalDataSource();

@riverpod
Stream<List<String>> favoritesList(Ref ref) {
  return favoritesLocalDataSource.watchFavorites();
}

@riverpod
Future<void> toggleFavorite(Ref ref, String idiom) async {
  await favoritesLocalDataSource.toggleFavorite(idiom);
}

@riverpod
Future<bool> isFavorite(Ref ref, String idiom) async {
  return favoritesLocalDataSource.isFavorite(idiom);
}
