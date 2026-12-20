import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

enum NotesStatus { initial, createNewNote }

class NotesStates extends Equatable {
  final List<NoteModel> notes;
  final NotesStatus status;

  const NotesStates({this.status = NotesStatus.initial, this.notes = const []});

  NotesStates copyWith({
    List<NoteModel>? notes,
    NotesStatus? status,
    Color? noteColor,
  }) {
    return NotesStates(
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [notes, status];
}
