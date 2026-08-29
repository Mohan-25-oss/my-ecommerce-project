# Performance Improvement and Bug Fixes

Based on the logs and code analysis, I've identified several areas where the app's performance can be improved and critical bugs can be fixed. The reported frame skips and Main Thread overload are likely due to a combination of heavy initialization and unoptimized widget rebuilding.

## User Review Required

> [!IMPORTANT]
> I found several functional bugs (e.g., the Splash Screen never moves to the next screen) and invalid Dart syntax (like `.circular` instead of `BorderRadius.circular`) that might be causing silent failures or compilation issues.

> [!TIP]
> Using `IndexedStack` for navigation will significantly improve the smoothness of tab switching by keeping screens in memory instead of rebuilding them from scratch.

## Proposed Changes

### Core App & Initialization

#### [MODIFY] [splash_screen.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/auth/presentation/screen/splash_screen.dart)
- Fix `_moveToNextScreen` call in `initState` (add parentheses).
- Fix `ThemeChangerDropdown` where `themeProvider.currentThemeMode` was being accessed but not updated.

#### [MODIFY] [theme_provider.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/app/providers/theme_provider.dart) & [locale_provider.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/app/providers/locale_provider.dart)
- Fix incorrect SharedPreferences keys.
- Ensure efficient loading of settings.

### Navigation & Performance

#### [MODIFY] [main_nav_holder_screen.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/shared/presentation/screens/main_nav_holder_screen.dart)
- Replace simple list indexing with `IndexedStack` to preserve tab state.
- Fix the placeholder bug where the 'Cart' tab shows the `HomeScreen`.

#### [MODIFY] [home_search_bar.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/home/presentation/widgets/home_search_bar.dart)
- Fix invalid shorthand `.search` to `TextInputAction.search`.

### Code Hygiene

#### [MODIFY] [sign_up_screen.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/auth/presentation/screen/sign_up_screen.dart)
- Properly dispose of all `TextEditingController`s.
- Fix invalid shorthands like `.onUserInteraction`.

## Final Polish & Optimization

Based on the latest logs and analysis, I will apply a final layer of optimization to ensure the best possible performance and code quality.

### [MODIFY] [crafty_bay_app.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/app/crafty_bay_app.dart)
- Use `Consumer2<LocaleProvider, ThemeProvider>` to avoid nested consumers and redundant rebuilds.
- Clean up the builder logic for better readability.

### [MODIFY] [splash_screen.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/auth/presentation/screen/splash_screen.dart)
- Add `if (!mounted) return;` before navigation to avoid "context used across async gaps" warnings and potential crashes.
- Remove unused imports.

### [MODIFY] [sign_up_screen.dart](file:///C:/Users/monmo/StudioProjects/ecommerce/lib/features/auth/presentation/screen/sign_up_screen.dart)
- Remove unused imports and the unreferenced `_onTapSignInButton` method.
