import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _keyLocale = 'locale';
  static const String _keyIsFirstTime = 'is_first_time';
  static const String _keyStreak = 'streak';
  static const String _keyLastSpokenDate = 'last_spoken_date';
  static const String _keyConfidence = 'confidence';

  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  Future<void> setLocale(String locale) async {
    await _prefs.setString(_keyLocale, locale);
  }

  String getLocale() {
    return _prefs.getString(_keyLocale) ?? 'en';
  }

  Future<void> setFirstTime(bool isFirstTime) async {
    await _prefs.setBool(_keyIsFirstTime, isFirstTime);
  }

  bool isFirstTime() {
    return _prefs.getBool(_keyIsFirstTime) ?? true;
  }

  int getStreak() {
    return _prefs.getInt(_keyStreak) ?? 0;
  }

  Future<void> setStreak(int streak) async {
    await _prefs.setInt(_keyStreak, streak);
  }

  double getConfidence() {
    return _prefs.getDouble(_keyConfidence) ?? 0.0;
  }

  Future<void> setConfidence(double confidence) async {
    await _prefs.setDouble(_keyConfidence, confidence);
  }

  String? getLastSpokenDate() {
    return _prefs.getString(_keyLastSpokenDate);
  }

  Future<void> setLastSpokenDate(String date) async {
    await _prefs.setString(_keyLastSpokenDate, date);
  }
}
