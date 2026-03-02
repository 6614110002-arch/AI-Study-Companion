import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/core/error/failure.dart';
import 'package:ai_study_companion/features/notes/domain/repositories/note_repository.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/summarize_note.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late SummarizeNote usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = SummarizeNote(mockRepository);
  });

  const tContent = 'This is a long note content that needs summarizing.';
  const tSummary = '• Key point 1\n• Key point 2';

  test('should return summary string on success', () async {
    // arrange
    when(() => mockRepository.summarizeNote(tContent))
        .thenAnswer((_) async => const Right(tSummary));

    // act
    final result = await usecase(
      const SummarizeNoteParams(content: tContent),
    );

    // assert
    expect(result, const Right(tSummary));
    verify(() => mockRepository.summarizeNote(tContent)).called(1);
  });

  test('should return ServerFailure when API fails', () async {
    // arrange
    when(() => mockRepository.summarizeNote(tContent)).thenAnswer(
      (_) async => const Left(ServerFailure(message: 'API Error')),
    );

    // act
    final result = await usecase(
      const SummarizeNoteParams(content: tContent),
    );

    // assert
    expect(result, const Left(ServerFailure(message: 'API Error')));
  });

  test('should return NetworkFailure when offline', () async {
    // arrange
    when(() => mockRepository.summarizeNote(tContent)).thenAnswer(
      (_) async => const Left(NetworkFailure()),
    );

    // act
    final result = await usecase(
      const SummarizeNoteParams(content: tContent),
    );

    // assert
    expect(result, const Left(NetworkFailure()));
  });
}