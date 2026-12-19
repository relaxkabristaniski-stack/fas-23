import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeViewModel extends ChangeNotifier {
  final SharedPreferences preferences;

  ThemeViewModel(this.preferences);

  bool get isDark => preferences.getBool('dark') ?? false;

  Future<void> changeTheme() async {
    await preferences.setBool('dark', !isDark);
    notifyListeners();
  }
}