import '../../domain/entities/idiom.dart';

class IdiomModel extends Idiom {
  IdiomModel({
    required super.id,
    required super.idiom,
    required super.meaning,
    required super.useCase,
    required super.example1,
    required super.example2,
    required super.origin,
    super.isFavorite = false,
  });

  factory IdiomModel.fromJson(Map<String, dynamic> json) {
    return IdiomModel(
      id: json['id'],
      idiom: json['idiom'],
      meaning: json['meaning'],
      useCase: json['use-case'],
      example1: json['Example1'],
      example2: json['Example2'],
      origin: json['origin'],
    );
  }

  // Add copyWith method
  IdiomModel copyWith({
    int? id,
    String? idiom,
    String? meaning,
    String? useCase,
    String? example1,
    String? example2,
    String? origin,
    bool? isFavorite,
  }) {
    return IdiomModel(
      id: id ?? this.id,
      idiom: idiom ?? this.idiom,
      meaning: meaning ?? this.meaning,
      useCase: useCase ?? this.useCase,
      example1: example1 ?? this.example1,
      example2: example2 ?? this.example2,
      origin: origin ?? this.origin,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  // Convert to entity
  Idiom toEntity() {
    return Idiom(
      id: id,
      idiom: idiom,
      meaning: meaning,
      useCase: useCase,
      example1: example1,
      example2: example2,
      origin: origin,
      isFavorite: isFavorite,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'idiom': idiom,
    'meaning': meaning,
    'use-case': useCase,
    'Example1': example1,
    'Example2': example2,
    'origin': origin,
    'isFavorite': isFavorite,
  };
}