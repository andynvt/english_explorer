import 'package:flutter/foundation.dart';
import '../data/repositories/settings_repository.dart';

class ProfileViewModel extends ChangeNotifier {
  final SettingsRepository settingsRepository;
  String name = 'John Doe';
  String email = 'johndoe@email.com';
  int wordsLearned = 156;
  int sentencesLearned = 89;
  int placesExplored = 12;
  bool notificationsOn = true;
  String language = 'Vietnamese';
  String version = 'v1.0.0';

  ProfileViewModel({required this.settingsRepository});

  Future<void> initialize() async {
    final lang = await settingsRepository.getLanguage();
    if (lang != null && lang.isNotEmpty) {
      language = lang;
      notifyListeners();
    }
  }

  void toggleNotifications() {
    notificationsOn = !notificationsOn;
    notifyListeners();
  }

  Future<void> setLanguage(String value) async {
    language = value;
    await settingsRepository.setLanguage(value);
    notifyListeners();
  }
}
