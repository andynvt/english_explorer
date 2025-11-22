import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/models/vocabulary_item.dart';
import '../data/models/sentence_item.dart';
import '../data/repositories/settings_repository.dart';
import '../core/services/location_service.dart';

class HomeViewModel extends ChangeNotifier {
  final SettingsRepository settingsRepository;
  final LocationService locationService;
  final List<String> contexts = const ['Cafe', 'Supermarket', 'Airport', 'Restaurant', 'Office'];
  String currentContext = 'Cafe';
  String locationQuery = '';
  List<String> nearby = const ['Cafe', 'Restaurant', 'Office'];

  List<VocabularyItem> vocab = [
    VocabularyItem(title: 'Coffee'),
    VocabularyItem(title: 'Croissant'),
    VocabularyItem(title: 'Espresso Machine'),
  ];

  List<SentenceItem> sentences = [
    SentenceItem(text: 'Can I have a coffee, please?'),
    SentenceItem(text: 'What would you recommend?'),
    SentenceItem(text: "I'd like it to go."),
    SentenceItem(text: 'How much is this?'),
    SentenceItem(text: 'Do you have oat milk?'),
  ];

  int tabIndex = 0;
  final FlutterTts _tts = FlutterTts();

  HomeViewModel({required this.settingsRepository, required this.locationService});

  Future<void> initialize() async {
    await settingsRepository.getLastEmail();
    nearby = await locationService.getNearbyContexts();
    await _configureTts();
    notifyListeners();
  }

  void selectContext(String value) {
    currentContext = value;
    notifyListeners();
  }

  void setTab(int index) {
    tabIndex = index;
    notifyListeners();
  }

  Future<void> _configureTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    // iOS best practices
    await _tts.awaitSpeakCompletion(true);
  }

  Future<void> playVocabAudio(VocabularyItem item) async {
    await _tts.stop();
    await _tts.speak(item.title);
  }

  Future<void> playSentenceAudio(SentenceItem item) async {
    await _tts.stop();
    await _tts.speak(item.text);
  }

  void setLocationQuery(String q) {
    locationQuery = q;
    notifyListeners();
  }

  List<String> locationSuggestions() {
    final source = nearby.isNotEmpty ? nearby : contexts;
    if (locationQuery.isEmpty) return source;
    final q = locationQuery.toLowerCase();
    return source.where((c) => c.toLowerCase().contains(q)).toList();
  }

  Future<void> useCurrentLocation() async {
    final contextsNearMe = await locationService.getNearbyContexts();
    if (contextsNearMe.isNotEmpty) {
      currentContext = contextsNearMe.first;
      nearby = contextsNearMe;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
