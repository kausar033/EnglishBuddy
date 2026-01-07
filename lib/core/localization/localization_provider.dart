import 'package:flutter/material.dart';
import '../constants/app_strings.dart';

class LocalizationProvider extends ChangeNotifier {
  String _locale = 'en';

  String get locale => _locale;

  void setLocale(String locale) {
    if (locale == 'en' || locale == 'bn') {
      _locale = locale;
      notifyListeners();
    }
  }

  String translate(String key) {
    return AppStrings.localizedValues[_locale]?[key] ?? key;
  }
}
