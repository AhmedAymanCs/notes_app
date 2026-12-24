import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:notes/core/constants/constants.dart';
import 'package:notes/core/di/get_it.dart';
import 'package:notes/core/router/app_router.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/core/utils/theme_manager.dart';
import 'package:notes/features/notes/data/models/note_model.dart';
import 'package:notes/features/notes/data/models/note_model_adapter.dart';

void main() async {
  await Hive.initFlutter();
  setupDependencies();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(Constants.boxName); ////////////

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
