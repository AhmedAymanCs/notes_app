import 'package:equatable/equatable.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

enum NotesStatus { initail, createNewNote }

class NotesStates extends Equatable {
  final List<NoteModel> notes;
  final NotesStatus status;

  const NotesStates({this.status = NotesStatus.initail, this.notes = const []});

  NotesStates copyWith({List<NoteModel>? notes, NotesStatus? status}) {
    return NotesStates(
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [notes, status];
}
