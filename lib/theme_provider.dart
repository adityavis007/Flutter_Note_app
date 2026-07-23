import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {

  bool _isDarkMode = false;

  bool getThemeValue() => _isDarkMode;

  Future<void> updateTheme({required bool value}) async {

    _isDarkMode = value;

    var pref = await SharedPreferences.getInstance();
    await pref.setBool("isDarkMode", value);

    notifyListeners();
  }

  Future<void> loadTheme() async {

    var pref = await SharedPreferences.getInstance();

    _isDarkMode = pref.getBool("isDarkMode") ?? false;

    notifyListeners();
  }

}

