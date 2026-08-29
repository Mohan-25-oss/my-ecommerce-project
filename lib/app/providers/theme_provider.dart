import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  final SharedPreferences _sharedPreferences;
  final String _themeKey = 'themeMode';

  ThemeProvider(this._sharedPreferences);

  ThemeMode _currentThemeMode = ThemeMode.system;

  List<ThemeMode> get themeMode => [
    ThemeMode.system,
    ThemeMode.light,
    ThemeMode.dark
  ];

  ThemeMode get currentThemeMode => _currentThemeMode;

  void changeThemeMode(ThemeMode mode){
    _currentThemeMode = mode;
    _savCurrentThemeMode(mode);
    notifyListeners();
  }

  Future<void> init() async{
    _setCurrentThemeMode();
  }

  Future<void> _savCurrentThemeMode(ThemeMode mode) async {
    await _sharedPreferences.setString(_themeKey, mode.name);
  }

  void _setCurrentThemeMode() {
    String? themeMode = _sharedPreferences.getString(_themeKey);
    if (themeMode != null) {
      _currentThemeMode = _getThemeMode(themeMode);
    }
  }

  ThemeMode _getThemeMode(String? themeMode){
    switch(themeMode){
      case 'dark' :
        return ThemeMode.dark;
      case 'light' :
        return ThemeMode.light;
      default :
        return ThemeMode.system;
    }
  }
}

