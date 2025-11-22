import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/repositories/journal_repository.dart';
import '../data/models/journal_entry.dart';

class BreakdownItem {
  final String token;
  final String explanation;
  BreakdownItem(this.token, this.explanation);
}

class SentenceLesson {
  final String context;
  final String sentence;
  final List<BreakdownItem> breakdown;
  SentenceLesson({required this.context, required this.sentence, required this.breakdown});
}

class SentenceLearningViewModel extends ChangeNotifier {
  final JournalRepository journalRepository;
  final FlutterTts _tts = FlutterTts();
  final List<SentenceLesson> lessons = [
    SentenceLesson(
      context: 'Cafe',
      sentence: 'Can I have a coffee, please?',
      breakdown: [
        BreakdownItem('Can I have', 'Used to politely request something'),
        BreakdownItem('coffee', 'The drink you want to order'),
        BreakdownItem('please', 'Makes the request more polite'),
      ],
    ),
    SentenceLesson(
      context: 'Cafe',
      sentence: 'What would you recommend?',
      breakdown: [
        BreakdownItem('What would you', 'Polite way to ask for suggestion'),
        BreakdownItem('recommend', 'To suggest something as good'),
      ],
    ),
    SentenceLesson(
      context: 'Airport',
      sentence: 'Where is the boarding gate?',
      breakdown: [
        BreakdownItem('boarding gate', 'The place you enter the plane'),
      ],
    ),
  ];

  int index = 0;
  bool showTranslation = false;

  SentenceLearningViewModel({required this.journalRepository});

  SentenceLesson get current => lessons[index];
  int get total => lessons.length;

  Future<void> _configureTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.awaitSpeakCompletion(true);
  }

  void _ensureTtsConfigured() {
    _configureTts();
  }

  Future<void> playAudio() async {
    _ensureTtsConfigured();
    await _tts.stop();
    await _tts.speak(current.sentence);
  }

  void toggleTranslation() {
    showTranslation = !showTranslation;
    notifyListeners();
  }

  void next() {
    if (index < lessons.length - 1) {
      index++;
      showTranslation = false;
      notifyListeners();
    }
  }

  void previous() {
    if (index > 0) {
      index--;
      showTranslation = false;
      notifyListeners();
    }
  }

  Future<void> saveToJournal() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final entry = JournalEntry(
      id: 'sent_${now}',
      title: current.sentence,
      pronunciation: '',
      example: '',
      createdAt: now,
      imageUrl: 'https://picsum.photos/seed/sent_${now}/200/200',
    );
    await journalRepository.add(entry);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
