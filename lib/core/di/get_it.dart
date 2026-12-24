import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:notes/core/constants/constants.dart';
import 'package:notes/features/notes/data/data_source/notes_data_source.dart';
import 'package:notes/features/notes/data/models/note_model.dart';
import 'package:notes/features/notes/data/repository/note_repository.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<NotesDataSource>(
    () => NotesDataSourceImpl(getIt<Box<NoteModel>>()),
  );
  getIt.registerLazySingleton<Box<NoteModel>>(
    () => Hive.box<NoteModel>(Constants.boxName),
  );
  getIt.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(getIt<NotesDataSourceImpl>()),
  );

  getIt.registerFactory<NotesCubit>(() => NotesCubit(getIt<NoteRepository>()));
}
