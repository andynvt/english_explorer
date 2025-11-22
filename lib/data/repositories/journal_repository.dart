import 'package:hive/hive.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  static const _boxName = 'journal';

  Future<Box<JournalEntry>> _box() async {
    return await Hive.openBox<JournalEntry>(_boxName);
  }

  Future<void> add(JournalEntry entry) async {
    final b = await _box();
    await b.put(entry.id, entry);
  }

  Future<List<JournalEntry>> all() async {
    final b = await _box();
    return b.values.toList(growable: false);
  }
}
