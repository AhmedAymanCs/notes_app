import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/features/notes/logic/notes_states.dart';

class NotesCubit extends Cubit<NotesStates> {
  NotesCubit() : super(NotesStates());

  void createNewNote() =>
      emit(state.copyWith(status: NotesStatus.createNewNote));

  void resetStatus() => emit(state.copyWith(status: NotesStatus.initial));
}
