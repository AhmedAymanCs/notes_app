import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';
import 'package:notes/features/notes/logic/notes_states.dart';
import 'package:notes/features/notes/presentation/widgets/note_card.dart';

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
      body: Column(
        children: [
          BlocConsumer<NotesCubit, NotesStates>(
            listener: (context, state) {
              if (state.status == NotesStatus.createNewNote) {
                Navigator.pushNamed(
                  context,
                  Routes.writeNote,
                ).then((value) => cubit.resetStatus());
              }
            },
            builder: (context, state) => Expanded(
              child: ListView.builder(
                itemCount: state.notes.length,
                itemBuilder: (context, index) =>
                    NoteCard(note: state.notes[index]),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.white,
        foregroundColor: ColorManager.primaryColor,
        onPressed: cubit.createNewNote,
        child: Icon(Icons.add),
      ),
    );
  }
}
