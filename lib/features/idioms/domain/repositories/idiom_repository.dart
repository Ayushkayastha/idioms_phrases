// lib/features/idioms/domain/repositories/idiom_repository.dart
import '../entities/idiom.dart';

abstract class IdiomRepository {
  Future<List<Idiom>> getIdioms();
  void toggleFavorite(Idiom idiom);
}
