import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notes/data/models/note_model.dart';
import 'package:notes/features/notes/data/repository/note_repository.dart';
import 'package:notes/features/notes/logic/notes_states.dart';

class NotesCubit extends Cubit<NotesStates> {
  NotesCubit(this.noteDataRepo)
    : super(NotesStates(notes: noteDataRepo.getNotes()));

  final NoteRepository noteDataRepo;

  void createNewNote() =>
      emit(state.copyWith(status: NotesStatus.createNewNote));

  void resetStatus() => emit(state.copyWith(status: NotesStatus.initial));

  Future<void> addNote({
    required String title,
    required String note,
    required Color color,
  }) async {
    final newNote = NoteModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      note: note,
      cardColor: color,
    );
    await noteDataRepo.saveNote(newNote);
    emit(
      state.copyWith(
        notes: noteDataRepo.getNotes(),
        status: NotesStatus.initial,
      ),
    );
  }

  void search(String query) {
    final text = query.trim().toLowerCase();
    final result = text.isEmpty
        ? <NoteModel>[]
        : state.notes
              .where(
                (n) =>
                    n.title.toLowerCase().contains(text) ||
                    n.note.toLowerCase().contains(text),
              )
              .toList();
    emit(state.copyWith(searchNotes: result, status: NotesStatus.search));
  }

  Future<void> deleteNote(String id) async {
    emit(
      state.copyWith(
        notes: state.notes.where((n) => n.id != id).toList(),
        searchNotes: state.searchNotes.where((n) => n.id != id).toList(),
        status: NotesStatus.delete,
      ),
    );
    await noteDataRepo.deleteNote(id);
  }
}
