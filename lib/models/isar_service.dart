import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'note.dart';

class IsarService {
  static late Isar isar;

  static Future<void> init() async {
    if (kIsWeb) {
      // 🌐 Web (بدون path)
      isar = await Isar.open(
        [NoteSchema], directory: '',
      );
    } else {
      // 📱 Mobile / Desktop
      final dir = await getApplicationDocumentsDirectory();

      isar = await Isar.open(
        [NoteSchema],
        directory: dir.path,
      );
    }
  }
}