import 'package:flutter/foundation.dart';
import '../core/services/app_initializer.dart';

class AppViewModel extends ChangeNotifier {
  bool _initialized = false;
  bool get initialized => _initialized;

  Future<void> initialize() async {
    if (_initialized) return;
    await AppInitializer.init();
    _initialized = true;
    notifyListeners();
  }
}
