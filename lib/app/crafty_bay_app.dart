import 'package:ecommerce/app/app_theme.dart';
import 'package:ecommerce/app/providers/locale_provider.dart';
import 'package:ecommerce/app/providers/theme_provider.dart';
import 'package:ecommerce/app/routes.dart';
import 'package:ecommerce/features/shared/presentation/providers/main_nav_holder_provider.dart';
import 'package:ecommerce/features/auth/presentation/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations.dart';

class CraftyBayApp extends StatefulWidget {
  final SharedPreferences sharedPreferences;
  const CraftyBayApp({super.key, required this.sharedPreferences});

  @override
  State<CraftyBayApp> createState() => _CraftyBayAppState();
}

class _CraftyBayAppState extends State<CraftyBayApp> {
  late final LocaleProvider _localeProvider;
  late final ThemeProvider _themeProvider;

  @override
  void initState() {
    super.initState();
    _localeProvider = LocaleProvider(widget.sharedPreferences);
    _themeProvider = ThemeProvider(widget.sharedPreferences);
    _themeProvider.init();
    _localeProvider.init();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _localeProvider),
        ChangeNotifierProvider.value(value: _themeProvider),
        ChangeNotifierProvider(create: (_) => MainNavHolderProvider()),
      ],
      child: Consumer2<LocaleProvider, ThemeProvider>(
        builder: (context, localeProvider, themeProvider, _) {
          return MaterialApp(
            title: 'Crafty Bay',
            initialRoute: SplashScreen.name,
            onGenerateRoute: AppRoutes.onGenerateRoute,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.currentThemeMode,
            supportedLocales: localeProvider.supportedLocales,
            locale: localeProvider.currentLocale,
          );
        },
      ),
    );
  }
}
