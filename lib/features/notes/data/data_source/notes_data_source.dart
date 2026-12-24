import 'package:hive_ce/hive.dart';
import 'package:notes/core/constants/constants.dart';
import 'package:notes/core/di/get_it.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

abstract class NotesDataSource {
  List<NoteModel> getNotes();
  Future<void> saveNote(NoteModel note);
  Future<void> deleteNote(String id);
}

class NotesDataSourceImpl implements NotesDataSource {
  NotesDataSourceImpl(this._box);
  final Box<NoteModel> _box;

  @override
  List<NoteModel> getNotes() => _box.values.toList();
  @override
  Future<void> saveNote(NoteModel note) => _box.put(note.id, note);
  @override
  Future<void> deleteNote(String id) => _box.delete(id);
}
