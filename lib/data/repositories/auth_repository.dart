class AuthRepository {
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return email.isNotEmpty && password.length >= 4;
  }

  Future<bool> register(String fullName, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final ok = fullName.isNotEmpty && email.isNotEmpty && password.length >= 8;
    return ok;
  }

  Future<bool> loginWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }

  Future<bool> loginWithFacebook() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }
}
