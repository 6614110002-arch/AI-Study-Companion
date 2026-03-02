import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/core/error/failure.dart';
import 'package:ai_study_companion/core/usecase/usecase.dart';
import 'package:ai_study_companion/features/notes/domain/entities/note.dart';
import 'package:ai_study_companion/features/notes/domain/repositories/note_repository.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/get_all_notes.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late GetAllNotes usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = GetAllNotes(mockRepository);
  });

  final tNotes = [
    Note(
      id: 1,
      title: 'Test Note',
      content: 'Test Content',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    ),
  ];

  test('should return list of notes from repository', () async {
    // arrange
    when(() => mockRepository.getAllNotes())
        .thenAnswer((_) async => Right(tNotes));

    // act
    final result = await usecase(const NoParams());

    // assert
    expect(result, Right(tNotes));
    verify(() => mockRepository.getAllNotes()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return DatabaseFailure when repository fails', () async {
    // arrange
    when(() => mockRepository.getAllNotes()).thenAnswer(
      (_) async => const Left(DatabaseFailure(message: 'DB Error')),
    );

    // act
    final result = await usecase(const NoParams());

    // assert
    expect(result, const Left(DatabaseFailure(message: 'DB Error')));
    verify(() => mockRepository.getAllNotes()).called(1);
  });
}