import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notes/data/models/note_model.dart';
import 'package:notes/features/notes/data/repository/note_repository.dart';
import 'package:notes/features/notes/logic/notes_states.dart';

class NotesCubit extends Cubit<NotesStates> {
  final NoteRepository noteDataRepo;
  NotesCubit(this.noteDataRepo) : super(const NotesStates());

  void createNewNote() =>
      emit(state.copyWith(status: NotesStatus.createNewNote));

  void resetStatus() => emit(state.copyWith(status: NotesStatus.initial));

  void addNote({
    required String title,
    required String note,
    required Color color,
  }) {
    final String id = DateTime.now().microsecondsSinceEpoch.toString();
    final newNote = NoteModel(
      title: title,
      note: note,
      cardColor: color,
      id: id,
    );
    emit(
      state.copyWith(
        notes: [...state.notes, newNote],
        status: NotesStatus.initial,
      ),
    );
  }

  void search(String query) {
    final text = query.trim().toLowerCase();
    if (text.isEmpty) {
      emit(state.copyWith(searchNotes: []));
    } else {
      final result = state.notes
          .where(
            (item) =>
                item.title.toLowerCase().contains(text) ||
                item.note.toLowerCase().contains(text),
          )
          .toList();
      emit(state.copyWith(searchNotes: result));
    }
  }

  void deleteNote(String id) {
    emit(
      state.copyWith(
        notes: _removeFromNoteListById(List.from(state.notes), id),
        searchNotes: _removeFromNoteListById(List.from(state.searchNotes), id),
        status: NotesStatus.delete,
      ),
    );
  }

  List<NoteModel> _removeFromNoteListById(List<NoteModel> list, String id) {
    list.removeWhere((item) => item.id == id);
    return list;
  }
}
