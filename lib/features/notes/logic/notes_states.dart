import 'package:equatable/equatable.dart';

enum NotesStatus { initail }

class NotesStates extends Equatable {
  final List
  final NotesStatus notesStatus;

  const NotesStates({this.notesStatus = NotesStatus.initail});
  @override
  List<Object?> get props => throw UnimplementedError();
}
