import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notes/data/models/note_model.dart';
import 'package:notes/features/notes/logic/notes_states.dart';

class NotesCubit extends Cubit<NotesStates> {
  NotesCubit() : super(const NotesStates());

  void createNewNote() =>
      emit(state.copyWith(status: NotesStatus.createNewNote));

  void resetStatus() => emit(state.copyWith(status: NotesStatus.initial));

  void addNote({
    required String title,
    required String note,
    required Color color,
  }) {
    if (title.trim().isEmpty && note.trim().isEmpty) return;
    final newNote = NoteModel(title: title, note: note, cardColor: color);
    emit(state.copyWith(notes: [...state.notes, newNote]));
  }
}
