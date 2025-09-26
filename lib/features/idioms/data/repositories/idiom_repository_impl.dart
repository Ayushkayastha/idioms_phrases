import '../../domain/entities/idiom.dart';
import '../../domain/repositories/idiom_repository.dart';
import '../datasources/idiom_local_data_source.dart';
import '../models/idiom_model.dart';

class IdiomRepositoryImpl implements IdiomRepository {
  final IdiomLocalDataSource localDataSource;

  IdiomRepositoryImpl(this.localDataSource);

  @override
  Future<List<Idiom>> getIdioms() async {
    final models = await localDataSource.loadIdioms();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> toggleFavorite(Idiom idiom) async {
    // Convert Idiom to IdiomModel for data source
    final model = IdiomModel(
      id: idiom.id,
      idiom: idiom.idiom,
      meaning: idiom.meaning,
      useCase: idiom.useCase,
      example1: idiom.example1,
      example2: idiom.example2,
      origin: idiom.origin,
      isFavorite: idiom.isFavorite,
    );
    await localDataSource.toggleFavorite(model);
  }
}