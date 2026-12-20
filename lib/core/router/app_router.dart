import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/features/notes/presentation/notes_screen.dart';

class AppRouter {
  static Route onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (context) => NotesBlocProvider());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(body: Center(child: Text('Wrong Route'))),
        );
    }
  }
}
