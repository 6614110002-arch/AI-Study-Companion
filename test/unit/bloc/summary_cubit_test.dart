import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/core/error/failure.dart';
import 'package:ai_study_companion/features/notes/domain/usecases/summarize_note.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/summary/summary_cubit.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/summary/summary_state.dart';

class MockSummarizeNote extends Mock implements SummarizeNote {}

void main() {
  late SummaryCubit cubit;
  late MockSummarizeNote mockSummarizeNote;

  setUpAll(() {
    registerFallbackValue(const SummarizeNoteParams(content: ''));
  });

  setUp(() {
    mockSummarizeNote = MockSummarizeNote();
    cubit = SummaryCubit(summarizeNote: mockSummarizeNote);
  });

  tearDown(() => cubit.close());

  const tContent = 'Long note content here.';
  const tSummary = '• Point 1\n• Point 2';

  blocTest<SummaryCubit, SummaryState>(
    'emits [SummaryLoading, SummaryLoaded] on success',
    build: () {
      when(() => mockSummarizeNote(any()))
          .thenAnswer((_) async => const Right(tSummary));
      return cubit;
    },
    act: (cubit) => cubit.summarize(tContent),
    expect: () => [
      const SummaryLoading(),
      const SummaryLoaded(summary: tSummary),
    ],
  );

  blocTest<SummaryCubit, SummaryState>(
    'emits [SummaryLoading, SummaryError] on failure',
    build: () {
      when(() => mockSummarizeNote(any())).thenAnswer(
        (_) async => const Left(ServerFailure(message: 'API failed')),
      );
      return cubit;
    },
    act: (cubit) => cubit.summarize(tContent),
    expect: () => [
      const SummaryLoading(),
      const SummaryError(message: 'API failed'),
    ],
  );

  blocTest<SummaryCubit, SummaryState>(
    'emits SummaryInitial after reset',
    build: () => cubit,
    act: (cubit) => cubit.reset(),
    expect: () => [const SummaryInitial()],
  );
}