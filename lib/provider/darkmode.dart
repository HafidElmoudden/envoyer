import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DarkModeProvider extends ChangeNotifier {
  bool? _isDarkMode;
  bool? get isDarkMode => _isDarkMode;
  final String _darkModeKey = "darkmode";

  Future<bool> toggleDarkMode({bool? value}) async  {
      SharedPreferences prefs = await SharedPreferences.getInstance();
    if(_isDarkMode == null) {
      prefs.setBool(_darkModeKey, value ?? true);
      _isDarkMode = value ?? true;
    } else {
      prefs.setBool(_darkModeKey, !_isDarkMode!);
      _isDarkMode = !_isDarkMode!;
    }

    notifyListeners();
    return _isDarkMode!;
  }

  Future<bool> isDarkModeEnabled() async {
    if(_isDarkMode == null) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if(prefs.getBool(_darkModeKey) == null) {
        _isDarkMode = false;
      } else {
        _isDarkMode = prefs.getBool(_darkModeKey);
      }
      notifyListeners();
    }
    return _isDarkMode!;
  }
}