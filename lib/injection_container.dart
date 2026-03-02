import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/dio_client.dart';
import 'core/theme/theme_cubit.dart';
import 'core/utils/constants.dart';
import 'features/notes/data/datasources/cache/note_cache_datasource.dart';
import 'features/notes/data/datasources/local/note_local_datasource.dart';
import 'features/notes/data/datasources/mlkit/text_recognition_datasource.dart';
import 'features/notes/data/datasources/remote/llm_remote_datasource.dart';
import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/domain/repositories/note_repository.dart';
import 'features/notes/domain/usecases/add_note.dart';
import 'features/notes/domain/usecases/delete_note.dart';
import 'features/notes/domain/usecases/get_all_notes.dart';
import 'features/notes/domain/usecases/search_notes.dart';
import 'features/notes/domain/usecases/summarize_note.dart';
import 'features/notes/domain/usecases/update_note.dart';
import 'features/notes/presentation/bloc/note/note_bloc.dart';
import 'features/notes/presentation/bloc/summary/summary_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ── External ───────────────────────────────────
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPrefs);

  await Hive.initFlutter();
  final summaryBox = await Hive.openBox<String>(AppConstants.summaryBoxName);
  sl.registerSingleton<Box<String>>(summaryBox);

  // ── Core ───────────────────────────────────────
  sl.registerLazySingleton<DioClient>(() => DioClient());

  sl.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(sl<SharedPreferences>()),
  );

  // ── Datasources ────────────────────────────────
  sl.registerLazySingleton<NoteLocalDatasource>(
    () => NoteLocalDatasourceImpl(),
  );

  sl.registerLazySingleton<NoteCacheDatasource>(
    () => NoteCacheDatasourceImpl(sl<Box<String>>()),
  );

  sl.registerLazySingleton<LlmRemoteDatasource>(
    () => LlmRemoteDatasourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<TextRecognitionDatasourceImpl>(
    () => TextRecognitionDatasourceImpl(),
  );

  // ── Repository ─────────────────────────────────
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(
      localDatasource: sl<NoteLocalDatasource>(),
      remoteDatasource: sl<LlmRemoteDatasource>(),
      cacheDatasource: sl<NoteCacheDatasource>(),
    ),
  );

  // ── Use Cases ──────────────────────────────────
  sl.registerLazySingleton(() => GetAllNotes(sl<NoteRepository>()));
  sl.registerLazySingleton(() => AddNote(sl<NoteRepository>()));
  sl.registerLazySingleton(() => UpdateNote(sl<NoteRepository>()));
  sl.registerLazySingleton(() => DeleteNote(sl<NoteRepository>()));
  sl.registerLazySingleton(() => SearchNotes(sl<NoteRepository>()));
  sl.registerLazySingleton(() => SummarizeNote(sl<NoteRepository>()));

  // ── BLoC / Cubit ───────────────────────────────
  sl.registerFactory<NoteBloc>(
    () => NoteBloc(
      getAllNotes: sl(),
      addNote: sl(),
      updateNote: sl(),
      deleteNote: sl(),
      searchNotes: sl(),
    ),
  );

  sl.registerFactory<SummaryCubit>(
    () => SummaryCubit(summarizeNote: sl()),
  );
}