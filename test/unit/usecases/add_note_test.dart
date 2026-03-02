import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/core/error/failure.dart';
import 'package:ai_study_companion/features/notes/domain/entities/note.dart';
import 'package:ai_study_companion/features/notes/domain/repositories/note_repository.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/add_note.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late AddNote usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = AddNote(mockRepository);
  });

  final tNote = Note(
    title: 'Test Note',
    content: 'Test Content',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  );

  test('should add note and return unit on success', () async {
    // arrange
    when(() => mockRepository.addNote(tNote))
        .thenAnswer((_) async => const Right(unit));

    // act
    final result = await usecase(AddNoteParams(note: tNote));

    // assert
    expect(result, const Right(unit));
    verify(() => mockRepository.addNote(tNote)).called(1);
  });

  test('should return DatabaseFailure when add fails', () async {
    // arrange
    when(() => mockRepository.addNote(tNote)).thenAnswer(
      (_) async => const Left(DatabaseFailure(message: 'Insert failed')),
    );

    // act
    final result = await usecase(AddNoteParams(note: tNote));

    // assert
    expect(result, const Left(DatabaseFailure(message: 'Insert failed')));
  });
}