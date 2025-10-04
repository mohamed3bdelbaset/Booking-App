import 'package:flutter/material.dart';

class myTheme extends ChangeNotifier {
  static String? isDark;
  ThemeMode currentTheme() {
    return isDark == 'light'
        ? ThemeMode.light
        : isDark == 'dark'
            ? ThemeMode.dark
            : ThemeMode.system;
  }

  void switchTheme(String mode) {
    isDark = mode;
    notifyListeners();
  }
}
