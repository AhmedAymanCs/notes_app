import 'package:flutter/material.dart';
import 'package:notes/core/router/app_router.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/core/utils/theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      darkTheme: ThemeManager.darkTheme,
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerate,
      initialRoute: Routes.home,
    );
  }
}
