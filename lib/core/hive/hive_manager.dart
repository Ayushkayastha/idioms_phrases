import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class HiveManager {
  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    // Open the favorites box
    await Hive.openBox('favorites');
  }
}