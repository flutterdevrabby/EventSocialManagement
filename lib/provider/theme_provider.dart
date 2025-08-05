import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../constants/app_constants.dart';

class ThemeProvider extends ChangeNotifier {
  bool isDarkMode = false;

  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  void toggleTheme(bool isDark) {
    isDarkMode = isDark;
    _saveThemeToPrefs(isDark);
    notifyListeners();
  }

  void _loadThemeFromPrefs() async {
    final box = GetStorage();
    isDarkMode = box.read(kKeyIsDarkMode) ?? false;
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // isDarkMode = prefs.getBool('isDarkMode') ?? false;
    // log('>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>Mode is : $isDarkMode');
    notifyListeners();
  }

  void _saveThemeToPrefs(bool isDark) async {
    final box = GetStorage();
    box.write(kKeyIsDarkMode, isDark);
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.setBool('isDarkMode', isDark);
  }
}
