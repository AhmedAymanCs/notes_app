import 'package:equatable/equatable.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

enum NotesStatus { initial, createNewNote, delete, search }

class NotesStates extends Equatable {
  final List<NoteModel> notes;
  final List<NoteModel> searchNotes;
  final NotesStatus status;

  const NotesStates({
    this.status = NotesStatus.initial,
    this.notes = const [],
    this.searchNotes = const [],
  });

  NotesStates copyWith({
    List<NoteModel>? notes,
    NotesStatus? status,
    List<NoteModel>? searchNotes,
  }) {
    return NotesStates(
      notes: notes ?? this.notes,
      status: status ?? this.status,
      searchNotes: searchNotes ?? this.searchNotes,
    );
  }

  @override
  List<Object?> get props => [notes, status, searchNotes];
}
