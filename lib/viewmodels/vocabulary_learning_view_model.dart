import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/repositories/journal_repository.dart';
import '../data/models/journal_entry.dart';

class VocabLesson {
  final String context;
  final String title;
  final String ipa;
  final String meaning;
  final String example;
  final String imageUrl;
  const VocabLesson({required this.context, required this.title, required this.ipa, required this.meaning, required this.example, required this.imageUrl});
}

class VocabularyLearningViewModel extends ChangeNotifier {
  final JournalRepository journalRepository;
  final FlutterTts _tts = FlutterTts();
  final List<VocabLesson> lessons = const [
    VocabLesson(
      context: 'Cafe',
      title: 'Coffee',
      ipa: 'ˈkɒfi',
      meaning: 'A hot drink made from roasted coffee beans',
      example: 'This coffee tastes amazing!',
      imageUrl: 'https://picsum.photos/seed/Coffee/800/400',
    ),
    VocabLesson(
      context: 'Cafe',
      title: 'Croissant',
      ipa: 'krwɑːˈsɒ̃',
      meaning: 'A flaky, buttery pastry often eaten for breakfast',
      example: 'I’ll have a croissant, please.',
      imageUrl: 'https://picsum.photos/seed/Croissant/800/400',
    ),
    VocabLesson(
      context: 'Cafe',
      title: 'Espresso',
      ipa: 'esˈpresəʊ',
      meaning: 'A strong coffee shot',
      example: 'I prefer an espresso after lunch.',
      imageUrl: 'https://picsum.photos/seed/Espresso/800/400',
    ),
  ];

  int index = 0;

  VocabularyLearningViewModel({required this.journalRepository});

  VocabLesson get current => lessons[index];
  int get total => lessons.length;

  Future<void> _configureTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.awaitSpeakCompletion(true);
  }

  void _ensureTtsConfigured() {
    // Fire-and-forget initial configuration
    _configureTts();
  }

  Future<void> playAudio() async {
    _ensureTtsConfigured();
    await _tts.stop();
    await _tts.speak(current.title);
  }

  void next() {
    if (index < lessons.length - 1) {
      index++;
      notifyListeners();
    }
  }

  void previous() {
    if (index > 0) {
      index--;
      notifyListeners();
    }
  }

  Future<void> saveToJournal() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final e = JournalEntry(
      id: 'vocab_${now}',
      title: current.title,
      pronunciation: current.ipa,
      example: current.example,
      createdAt: now,
      imageUrl: current.imageUrl,
    );
    await journalRepository.add(e);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
