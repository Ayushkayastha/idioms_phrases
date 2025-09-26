// lib/features/idioms/domain/entities/idiom.dart
class Idiom {
  final int id;
  final String idiom;
  final String meaning;
  final String useCase;
  final String example1;
  final String example2;
  final String origin;
  bool isFavorite;

  Idiom({
    required this.id,
    required this.idiom,
    required this.meaning,
    required this.useCase,
    required this.example1,
    required this.example2,
    required this.origin,
    this.isFavorite = false,
  });
}
