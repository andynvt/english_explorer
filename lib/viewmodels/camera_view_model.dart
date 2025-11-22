import 'package:flutter/foundation.dart';
import '../data/repositories/journal_repository.dart';
import '../data/models/journal_entry.dart';

enum CameraMode { scan, liveTranslate }

class CameraViewModel extends ChangeNotifier {
  final JournalRepository journalRepository;
  CameraMode mode = CameraMode.scan;
  List<String> overlays = ['Coffee Cup', 'Laptop', 'Notebook'];

  String? title;
  String? pronunciation;
  String? example;
  bool saving = false;

  CameraViewModel({required this.journalRepository});

  void setMode(CameraMode m) {
    mode = m;
    notifyListeners();
  }

  void capture() {
    title = 'Coffee Cup';
    pronunciation = 'ˈkɒfi kʌp';
    example = '"Can I get another coffee cup, please?"';
    notifyListeners();
  }

  Future<void> saveToJournal() async {
    if (title == null) return;
    saving = true;
    notifyListeners();
    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title!,
      pronunciation: pronunciation ?? '',
      example: example ?? '',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      imageUrl: 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/200/200',
    );
    await journalRepository.add(entry);
    saving = false;
    notifyListeners();
  }
}
