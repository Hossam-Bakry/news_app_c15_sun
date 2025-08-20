import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/routes/app_routes.dart';
import 'package:news_app_c15_sun/core/routes/page_routes_name.dart';
import 'package:news_app_c15_sun/core/theme_manager/app_theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppThemeManager.lightTheme,
      initialRoute: PageRoutesName.initial,
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
