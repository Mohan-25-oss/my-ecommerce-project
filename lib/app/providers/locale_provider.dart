import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  final SharedPreferences _sharedPreferences;
  final String _localeKey = 'locale';

  LocaleProvider(this._sharedPreferences);

  Locale _currentLocale = const Locale('en');

  Locale get currentLocale => _currentLocale;

  List<Locale> get supportedLocales => const [
    Locale('en'),
    Locale('bn'),
  ];

  void changeLocale(Locale locale){
    _currentLocale = locale;
    _savCurrentLocale(locale);
    notifyListeners();
  }

  Future<void> init() async{
    _setCurrentLocale();
  }

  Future<void> _savCurrentLocale(Locale locale) async {
    await _sharedPreferences.setString(_localeKey, locale.languageCode);
  }

  void _setCurrentLocale() {
    String? languageCode = _sharedPreferences.getString(_localeKey);
    if (languageCode != null) {
      _currentLocale = Locale(languageCode);
    }
  }
}

