import 'package:flutter/material.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/features/notes/presentation/notes_screen.dart';
import 'package:notes/features/notes/presentation/write_note/write_note.dart';

class AppRouter {
  static Route onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (context) => NotesBlocProvider());
      case Routes.writeNote:
        return MaterialPageRoute(builder: (context) => WriteNoteBlocProvider());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(body: Center(child: Text('Wrong Route'))),
        );
    }
  }
}
