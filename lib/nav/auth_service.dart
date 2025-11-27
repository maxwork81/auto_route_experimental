import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _isLoggedInKey = 'isLoggedIn';
  
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<bool> get isLoggedIn => Future.value(_prefs.getBool(_isLoggedInKey) ?? false);

  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(_isLoggedInKey, value);
  }

  Future<void> logout() async {
    await _prefs.setBool(_isLoggedInKey, false);
  }
}