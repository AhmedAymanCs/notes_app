import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';

class NotesBlocProvider extends StatelessWidget {
  const NotesBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit(),
      child: NotesScreen(),
    );
  }
}

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotesCubit>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: cubit.createNewNote,
        child: Icon(Icons.add),
      ),
    );
  }
}
