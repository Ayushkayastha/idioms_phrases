// lib/features/idioms/data/datasources/favorites_local_data_source.dart
import 'package:hive/hive.dart';

class FavoritesLocalDataSource {
  static const String boxName = 'favoritesBox';

  Future<void> toggleFavorite(String idiom) async {
    final box = await Hive.openBox<String>(boxName);

    if (box.containsKey(idiom)) {
      await box.delete(idiom);
    } else {
      await box.put(idiom, idiom);
    }
  }

  Future<bool> isFavorite(String idiom) async {
    final box = await Hive.openBox<String>(boxName);
    return box.containsKey(idiom);
  }

  Stream<List<String>> watchFavorites() async* {
    final box = await Hive.openBox<String>(boxName);

    yield box.values.toList();

    yield* box.watch().map((_) => box.values.toList());
  }
}
