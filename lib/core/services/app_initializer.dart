import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/journal_entry.dart';

class AppInitializer {
  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(JournalEntryAdapter());
    }
  }
}
