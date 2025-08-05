import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  Locale _locale = const Locale('en');
  bool _isRTL = false;

  Locale get locale => _locale;
  bool get isRTL => _isRTL;

  LanguageProvider() {
    _loadLanguagePreference();
  }

  Future<void> _loadLanguagePreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? languageCode = prefs.getString('language') ?? 'en';
    _setLocale(languageCode);
  }

  void _setLocale(String languageCode) {
    switch (languageCode) {
      case 'ar':
        _locale = const Locale('ar');
        _isRTL = true;
        break;
      default:
        _locale = const Locale('en');
        _isRTL = false;
    }
    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', languageCode);
    _setLocale(languageCode);
  }
}
