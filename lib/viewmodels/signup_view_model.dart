import 'package:flutter/foundation.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/settings_repository.dart';

class SignupViewModel extends ChangeNotifier {
  final AuthRepository authRepository;
  final SettingsRepository settingsRepository;

  String email = '';
  String password = '';
  String confirmPassword = '';
  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool isLoading = false;
  String? error;

  SignupViewModel({required this.authRepository, required this.settingsRepository});

  void setEmail(String v) {
    email = v;
    notifyListeners();
  }

  void setPassword(String v) {
    password = v;
    notifyListeners();
  }

  void setConfirm(String v) {
    confirmPassword = v;
    notifyListeners();
  }

  void toggleObscure1() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleObscure2() {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  Future<bool> signup() async {
    error = null;
    if (password != confirmPassword) {
      error = 'Passwords do not match';
      notifyListeners();
      return false;
    }
    isLoading = true;
    notifyListeners();
    final ok = await authRepository.login(email, password);
    isLoading = false;
    if (ok) {
      await settingsRepository.setLastEmail(email);
    } else {
      error = 'Failed to sign up';
    }
    notifyListeners();
    return ok;
  }
}
