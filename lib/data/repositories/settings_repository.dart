import 'package:hive/hive.dart';

class SettingsRepository {
  static const _boxName = 'settings';

  Future<Box> _box() async {
    return await Hive.openBox(_boxName);
  }

  Future<String?> getLastEmail() async {
    final b = await _box();
    return b.get('lastEmail') as String?;
  }

  Future<void> setLastEmail(String email) async {
    final b = await _box();
    await b.put('lastEmail', email);
  }

  Future<bool> isOnboardingComplete() async {
    final b = await _box();
    return (b.get('onboardingComplete') as bool?) ?? false;
  }

  Future<void> setOnboardingComplete(bool value) async {
    final b = await _box();
    await b.put('onboardingComplete', value);
  }

  Future<bool> isLoggedIn() async {
    final b = await _box();
    return (b.get('loggedIn') as bool?) ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final b = await _box();
    await b.put('loggedIn', value);
  }

  Future<String?> getLanguage() async {
    final b = await _box();
    return b.get('language') as String?;
  }

  Future<void> setLanguage(String value) async {
    final b = await _box();
    await b.put('language', value);
  }
}
