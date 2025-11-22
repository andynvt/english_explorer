import 'package:flutter/foundation.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/settings_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository authRepository;
  final SettingsRepository settingsRepository;

  String email = '';
  String password = '';
  bool obscurePassword = true;
  bool isLoading = false;
  String? error;

  LoginViewModel({
    required this.authRepository,
    required this.settingsRepository,
  });

  Future<void> initialize() async {
    final last = await settingsRepository.getLastEmail();
    if (last != null) {
      email = last;
      notifyListeners();
    }
  }

  void setEmail(String value) {
    email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    password = value;
    notifyListeners();
  }

  void toggleObscure() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<bool> login() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final ok = await authRepository.login(email, password);
    isLoading = false;
    if (ok) {
      await settingsRepository.setLastEmail(email);
      await settingsRepository.setLoggedIn(true);
    } else {
      error = 'Invalid credentials';
    }
    notifyListeners();
    return ok;
  }

  Future<bool> loginGoogle() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final ok = await authRepository.loginWithGoogle();
    isLoading = false;
    if (ok) {
      await settingsRepository.setLoggedIn(true);
    }
    notifyListeners();
    return ok;
  }

  Future<bool> loginFacebook() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final ok = await authRepository.loginWithFacebook();
    isLoading = false;
    if (ok) {
      await settingsRepository.setLoggedIn(true);
    }
    notifyListeners();
    return ok;
  }
}
