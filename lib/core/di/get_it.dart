import 'package:get_it/get_it.dart';
import 'package:notes/features/notes/data/data_source/notes_data_source.dart';
import 'package:notes/features/notes/data/repository/note_repository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<NotesDataSource>(() => NotesDataSourceImpl());
  getIt.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(getIt()),
  );
}
