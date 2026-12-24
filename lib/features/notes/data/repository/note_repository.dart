import 'package:notes/features/notes/data/data_source/notes_data_source.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

abstract class NoteRepository {
  List<NoteModel> getNotes();
  Future<void> saveNote(NoteModel note);
  Future<void> deleteNote(String id);
}

class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl(this._dataSource);

  final NotesDataSource _dataSource;

  @override
  List<NoteModel> getNotes() => _dataSource.getNotes();

  @override
  Future<void> saveNote(NoteModel note) => _dataSource.saveNote(note);

  @override
  Future<void> deleteNote(String id) => _dataSource.deleteNote(id);
}
