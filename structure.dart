// ai_study_companion/
// │
// ├── integration_test/
// │   └── app_test.dart
// │
// ├── test/
// │   ├── unit/
// │   │   ├── usecases/
// │   │   │   ├── get_notes_test.dart
// │   │   │   ├── add_note_test.dart
// │   │   │   └── summarize_note_test.dart
// │   │   └── bloc/
// │   │       ├── note_bloc_test.dart
// │   │       └── summary_cubit_test.dart
// │   │
// │   └── widget/
// │       └── add_note_form_test.dart
// │
// ├── lib/
// │   │
// │   ├── core/
// │   │   ├── error/
// │   │   │   ├── failure.dart
// │   │   │   └── exceptions.dart
// │   │   │
// │   │   ├── network/
// │   │   │   ├── dio_client.dart
// │   │   │   └── interceptors/
// │   │   │       ├── auth_interceptor.dart      (แนบ API Key)
// │   │   │       └── logging_interceptor.dart   (print log)
// │   │   │
// │   │   ├── usecase/
// │   │   │   └── usecase.dart                   (abstract base + NoParams)
// │   │   │
// │   │   ├── theme/
// │   │   │   ├── app_theme.dart
// │   │   │   └── theme_cubit.dart               (light/dark state)
// │   │   │
// │   │   └── utils/
// │   │       ├── constants.dart
// │   │       └── extensions.dart
// │   │
// │   ├── features/
// │   │   │
// │   │   ├── notes/
// │   │   │   │
// │   │   │   ├── domain/
// │   │   │   │   ├── entities/
// │   │   │   │   │   └── note.dart              (pure Dart, no dependencies)
// │   │   │   │   │
// │   │   │   │   ├── repositories/
// │   │   │   │   │   └── note_repository.dart   (abstract interface)
// │   │   │   │   │
// │   │   │   │   └── usecases/
// │   │   │   │       ├── get_all_notes.dart     → Either<Failure, List<Note>>
// │   │   │   │       ├── get_note_by_id.dart    → Either<Failure, Note>
// │   │   │   │       ├── add_note.dart          → Either<Failure, Unit>
// │   │   │   │       ├── update_note.dart       → Either<Failure, Unit>
// │   │   │   │       ├── delete_note.dart       → Either<Failure, Unit>
// │   │   │   │       └── search_notes.dart      → Either<Failure, List<Note>>
// │   │   │   │
// │   │   │   ├── data/
// │   │   │   │   ├── models/
// │   │   │   │   │   └── note_model.dart        (extends Note + .g.dart)
// │   │   │   │   │
// │   │   │   │   ├── datasources/
// │   │   │   │   │   ├── local/
// │   │   │   │   │   │   └── note_local_datasource.dart     (Isar / sqflite)
// │   │   │   │   │   │
// │   │   │   │   │   ├── cache/
// │   │   │   │   │   │   └── note_cache_datasource.dart     (Hive)
// │   │   │   │   │   │
// │   │   │   │   │   ├── remote/
// │   │   │   │   │   │   └── llm_remote_datasource.dart     (Dio + LLM API)
// │   │   │   │   │   │
// │   │   │   │   │   └── mlkit/
// │   │   │   │   │       └── text_recognition_datasource.dart
// │   │   │   │   │
// │   │   │   │   └── repositories/
// │   │   │   │       └── note_repository_impl.dart
// │   │   │   │
// │   │   │   └── presentation/
// │   │   │       ├── bloc/
// │   │   │       │   ├── note/
// │   │   │       │   │   ├── note_bloc.dart
// │   │   │       │   │   ├── note_event.dart
// │   │   │       │   │   └── note_state.dart
// │   │   │       │   │
// │   │   │       │   └── summary/
// │   │   │       │       ├── summary_cubit.dart
// │   │   │       │       └── summary_state.dart
// │   │   │       │
// │   │   │       ├── pages/
// │   │   │       │   ├── note_list_page.dart
// │   │   │       │   ├── add_note_page.dart
// │   │   │       │   ├── edit_note_page.dart
// │   │   │       │   └── note_detail_page.dart
// │   │   │       │
// │   │   │       └── widgets/
// │   │   │           ├── note_card.dart
// │   │   │           ├── summary_section.dart       (AnimatedContainer expand/collapse)
// │   │   │           ├── image_picker_button.dart
// │   │   │           └── ai_summary_button.dart
// │   │   │
// │   │   └── settings/
// │   │       └── presentation/
// │   │           ├── pages/
// │   │           │   └── settings_page.dart
// │   │           └── widgets/
// │   │               └── theme_toggle.dart
// │   │
// │   ├── injection_container.dart       (get_it registrations)
// │   ├── app_router.dart                (auto_route)
// │   ├── app_router.gr.dart             (auto-generated)
// │   └── main.dart
// │
// ├── .env                               (API Keys — gitignored)
// ├── .gitignore
// ├── build.yaml                         (json_serializable / freezed config)
// ├── pubspec.yaml
// └── README.md