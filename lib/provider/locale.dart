import 'package:flutter/material.dart';

enum LocaleCode {
  en,
  ar,
}

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');
  Locale get locale => _locale;
  
  LocaleCode getCurrentLocale() {
    if(_locale.languageCode == 'ar') {
      return LocaleCode.ar;
    } else {
      return LocaleCode.en;
    }
  }
  
  void toEnglish() {
    _locale = const Locale('en');
    notifyListeners();
  }

  void toArabic() {
    _locale = const Locale('ar');
    notifyListeners();
  }
}