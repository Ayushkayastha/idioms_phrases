import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import '../models/idiom_model.dart';

class IdiomLocalDataSource {
  Future<List<IdiomModel>> loadIdioms() async {
    final String response = await rootBundle.loadString('assets/idioms.json');
    final List data = jsonDecode(response);

    final box = await Hive.openBox('favorites');
    return data.map((e) {
      final idiom = IdiomModel.fromJson(e);
      final isFav = box.get(idiom.id, defaultValue: false);
      return idiom.copyWith(isFavorite: isFav);
    }).toList();
  }

  Future<void> toggleFavorite(IdiomModel idiom) async {
    final box = await Hive.openBox('favorites');
    final newFavoriteStatus = !idiom.isFavorite;
    await box.put(idiom.id, newFavoriteStatus);
  }
}