import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/core/error/failure.dart';
import 'package:ai_study_companion/core/usecase/usecase.dart';
import 'package:ai_study_companion/features/notes/domain/entities/note.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/add_note.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/delete_note.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/get_all_notes.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/search_notes.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/update_note.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_bloc.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_event.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_state.dart';

class MockGetAllNotes extends Mock implements GetAllNotes {}
class MockAddNote extends Mock implements AddNote {}
class MockUpdateNote extends Mock implements UpdateNote {}
class MockDeleteNote extends Mock implements DeleteNote {}
class MockSearchNotes extends Mock implements SearchNotes {}

void main() {
  late NoteBloc bloc;
  late MockGetAllNotes mockGetAllNotes;
  late MockAddNote mockAddNote;
  late MockUpdateNote mockUpdateNote;
  late MockDeleteNote mockDeleteNote;
  late MockSearchNotes mockSearchNotes;

  setUpAll(() {
    mockGetAllNotes = MockGetAllNotes();
    mockAddNote = MockAddNote();
    mockUpdateNote = MockUpdateNote();
    mockDeleteNote = MockDeleteNote();
    mockSearchNotes = MockSearchNotes();

    bloc = NoteBloc(
      getAllNotes: mockGetAllNotes,
      addNote: mockAddNote,
      updateNote: mockUpdateNote,
      deleteNote: mockDeleteNote,
      searchNotes: mockSearchNotes,
    );

    // register fallback values for mocktail
    registerFallbackValue(const NoParams());
    registerFallbackValue(AddNoteParams(note: Note(
      title: '', content: '',
      createdAt: DateTime(2024), updatedAt: DateTime(2024),
    )));
  });

  tearDown(() => bloc.close());

  final tNotes = [
    Note(
      id: 1,
      title: 'Test Note',
      content: 'Test Content',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    ),
  ];

  // ── LoadNotesEvent ──────────────────────────────
  group('LoadNotesEvent', () {
    blocTest<NoteBloc, NoteState>(
      'emits [NoteLoading, NotesLoaded] when successful',
      build: () {
        when(() => mockGetAllNotes(any()))
            .thenAnswer((_) async => Right(tNotes));
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadNotesEvent()),
      expect: () => [
        const NoteLoading(),
        NotesLoaded(notes: tNotes),
      ],
    );

    blocTest<NoteBloc, NoteState>(
      'emits [NoteLoading, NoteError] when fails',
      build: () {
        when(() => mockGetAllNotes(any())).thenAnswer(
          (_) async => const Left(DatabaseFailure(message: 'DB Error')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadNotesEvent()),
      expect: () => [
        const NoteLoading(),
        const NoteError(message: 'DB Error'),
      ],
    );
  });

  // ── SearchNotesEvent ────────────────────────────
  group('SearchNotesEvent', () {
    blocTest<NoteBloc, NoteState>(
      'emits NotesLoaded with isSearching=true when search succeeds',
      build: () {
        when(() => mockSearchNotes(any()))
            .thenAnswer((_) async => Right(tNotes));
        return bloc;
      },
      act: (bloc) => bloc.add(const SearchNotesEvent(query: 'test')),
      expect: () => [
        NotesLoaded(notes: tNotes, isSearching: true, searchQuery: 'test'),
      ],
    );
  });
}