import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/core/utils/styles_manager.dart';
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
      appBar: AppBar(
        title: Text(
          'Notes',
          style: StyleManager.title.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          BlocConsumer<NotesCubit, NotesStates>(
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: (context, state) {
              if (state.status == NotesStatus.createNewNote) {
                Navigator.pushNamed(
                  context,
                  Routes.writeNote,
                  arguments: cubit,
                ).then((value) => cubit.resetStatus());
              }
            },
            buildWhen: (previous, current) => previous.notes != current.notes,
            builder: (context, state) {
              if (state.notes.isEmpty) {
                return Expanded(
                  child: Center(
                    child: Text('No Notes yet.', style: StyleManager.bodyHint),
                  ),
                );
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.notes.length,
                    itemBuilder: (context, index) => NoteCard(
                      note: state.notes[index],
                      onDismissed: () => cubit.deleteNote(index),
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.white,
        foregroundColor: ColorManager.primaryColor,
        onPressed: cubit.createNewNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
