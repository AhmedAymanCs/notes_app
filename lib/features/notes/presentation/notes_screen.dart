import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/core/di/get_it.dart';
import 'package:notes/core/router/routes.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/core/utils/styles_manager.dart';
import 'package:notes/features/notes/data/repository/note_repository.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';
import 'package:notes/features/notes/logic/notes_states.dart';
import 'package:notes/features/notes/presentation/widgets/note_card.dart';

class NotesBlocProvider extends StatelessWidget {
  const NotesBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit(getIt<NoteRepository>()),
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
        titleSpacing: 16,
        title: Row(
          children: [
            Text(
              'Notes',
              style: StyleManager.title.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 40,
                child: TextField(
                  onChanged: cubit.search,
                  cursorColor: ColorManager.white,
                  style: StyleManager.body,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: StyleManager.bodyHint,
                    suffixIcon: const Icon(
                      Icons.search,
                      color: ColorManager.hintColor,
                    ),
                    filled: true,
                    fillColor: Colors.white10,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          BlocConsumer<NotesCubit, NotesStates>(
            listener: (context, state) {
              if (state.status == NotesStatus.createNewNote) {
                Navigator.pushNamed(
                  context,
                  Routes.writeNote,
                  arguments: cubit,
                );
              }
            },
            builder: (context, state) {
              if (state.notes.isEmpty) {
                return Expanded(
                  child: Center(
                    child: Text('No Notes yet.', style: StyleManager.bodyHint),
                  ),
                );
              } else if (state.searchNotes.isEmpty) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.notes.length,
                    itemBuilder: (context, index) => NoteCard(
                      note: state.notes[index],
                      onDismissed: () =>
                          cubit.deleteNote(state.notes[index].id),
                    ),
                  ),
                );
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.searchNotes.length,
                    itemBuilder: (context, index) => NoteCard(
                      note: state.searchNotes[index],
                      onDismissed: () =>
                          cubit.deleteNote(state.searchNotes[index].id),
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
