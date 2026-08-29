import 'package:ecommerce/features/auth/presentation/screen/sign_up_screen.dart';
import 'package:ecommerce/features/auth/presentation/screen/splash_screen.dart';
import 'package:ecommerce/features/products/presentation/screens/product_details_screen.dart';
import 'package:ecommerce/features/products/presentation/screens/products_by_category_screen.dart';
import 'package:ecommerce/features/shared/presentation/screens/main_nav_holder_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    late Widget widget;
    switch (settings.name) {
      case SplashScreen.name:
        widget = SplashScreen();
      case SignUpScreen.name:
        widget = SignUpScreen();
      case MainNavHolderScreen.name:
        widget = MainNavHolderScreen();
      case ProductDetailsScreen.name:
        widget = ProductDetailsScreen();
      case ProductsByCategoryScreen.name:
        final categoryName = settings.arguments as String;
        widget = ProductsByCategoryScreen(categoryName: categoryName);
    }
    return MaterialPageRoute(builder: (_) => widget);
  }
}
