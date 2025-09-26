import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/idiom.dart';
import '../../data/repositories/idiom_repository_impl.dart';
import '../../data/datasources/idiom_local_data_source.dart';

part 'idiom_providers.g.dart';

@riverpod
IdiomRepositoryImpl idiomRepository(Ref ref) {
  return IdiomRepositoryImpl(IdiomLocalDataSource());
}

@riverpod
class IdiomsNotifier extends _$IdiomsNotifier {
  @override
  Future<List<Idiom>> build() async {
    return ref.read(idiomRepositoryProvider).getIdioms();
  }

  Future<void> toggleFavorite(Idiom idiom) async {
    // Get current state
    final currentState = state;
    if (currentState is! AsyncData<List<Idiom>>) return;

    // Optimistically update UI
    state = AsyncData([
      for (final i in currentState.value)
        if (i.id == idiom.id)
          Idiom(
            id: i.id,
            idiom: i.idiom,
            meaning: i.meaning,
            useCase: i.useCase,
            example1: i.example1,
            example2: i.example2,
            origin: i.origin,
            isFavorite: !i.isFavorite,
          )
        else i
    ]);

    try {
      // Persist to storage
      await ref.read(idiomRepositoryProvider).toggleFavorite(idiom);
    } catch (e) {
      // Revert on error
      state = currentState;
      rethrow;
    }
  }
}