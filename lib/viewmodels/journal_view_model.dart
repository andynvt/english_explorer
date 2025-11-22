import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/repositories/journal_repository.dart';
import '../data/models/journal_entry.dart';

enum JournalTab { vocabulary, sentences }

class JournalViewModel extends ChangeNotifier {
  final JournalRepository journalRepository;
  JournalTab tab = JournalTab.vocabulary;
  List<JournalEntry> entries = [];
  List<SentenceRecord> sentences = [];
  Map<String, String> _images = {};
  final FlutterTts _tts = FlutterTts();

  JournalViewModel({required this.journalRepository});

  Future<void> initialize() async {
    entries = await journalRepository.all();
    if (entries.isEmpty) {
      final now = DateTime.now().millisecondsSinceEpoch;
      entries = [
        JournalEntry(id: '1', title: 'Coffee Cup', pronunciation: 'ˈkɒfi kʌp', example: '', createdAt: now, imageUrl: 'https://picsum.photos/seed/coffee/200/200'),
        JournalEntry(id: '2', title: 'Croissant', pronunciation: 'krwɑːˈsɒ̃', example: '', createdAt: now - 6 * 60 * 60 * 1000, imageUrl: 'https://picsum.photos/seed/croissant/200/200'),
        JournalEntry(id: '3', title: 'Espresso Machine', pronunciation: 'esˈpresəʊ məˈʃiːn', example: '', createdAt: now - 26 * 60 * 60 * 1000, imageUrl: 'https://picsum.photos/seed/espresso/200/200'),
        JournalEntry(id: '4', title: 'Menu', pronunciation: 'ˈmenjuː', example: '', createdAt: now - 48 * 60 * 60 * 1000, imageUrl: 'https://picsum.photos/seed/menu/200/200'),
      ];
    }
    _images = {for (final e in entries) e.title: e.imageUrl};
    final now2 = DateTime.now().millisecondsSinceEpoch;
    sentences = [
      SentenceRecord(text: 'Can I have a coffee, please?', context: 'Cafe', createdAt: now2),
      SentenceRecord(text: 'What would you recommend?', context: 'Cafe', createdAt: now2 - 2 * 60 * 60 * 1000),
      SentenceRecord(text: 'Where is the boarding gate?', context: 'Airport', createdAt: now2 - 26 * 60 * 60 * 1000),
      SentenceRecord(text: "I'd like to check in, please.", context: 'Airport', createdAt: now2 - 48 * 60 * 60 * 1000),
      SentenceRecord(text: 'Could I see the menu?', context: 'Restaurant', createdAt: now2 - 72 * 60 * 60 * 1000),
    ];
    await _configureTts();
    notifyListeners();
  }

  void setTab(JournalTab t) {
    tab = t;
    notifyListeners();
  }

  String recency(int createdAt) {
    final diff = DateTime.now().millisecondsSinceEpoch - createdAt;
    final hours = diff ~/ (1000 * 60 * 60);
    if (hours < 24) return 'Today';
    if (hours < 48) return 'Yesterday';
    final days = hours ~/ 24;
    return '$days days ago';
  }

  Future<void> _configureTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.awaitSpeakCompletion(true);
  }

  Future<void> playAudio(JournalEntry e) async {
    await _tts.stop();
    final toSpeak = e.title;
    await _tts.speak(toSpeak);
  }

  Future<void> speakSentence(SentenceRecord s) async {
    await _tts.stop();
    await _tts.speak(s.text);
  }

  String? imageFor(String title) => _images[title];

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}

class SentenceRecord {
  final String text;
  final String context;
  final int createdAt;
  SentenceRecord({required this.text, required this.context, required this.createdAt});
}
