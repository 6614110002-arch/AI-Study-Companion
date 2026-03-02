import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/summarize_note.dart';
import 'summary_state.dart';

class SummaryCubit extends Cubit<SummaryState> {
  final SummarizeNote summarizeNote;

  SummaryCubit({required this.summarizeNote}) : super(const SummaryInitial());

  Future<void> summarize(String content) async {
    emit(const SummaryLoading());

    final result = await summarizeNote(
      SummarizeNoteParams(content: content),
    );

    result.fold(
      (failure) => emit(SummaryError(message: failure.message)),
      (summary) => emit(SummaryLoaded(summary: summary)),
    );
  }

  void reset() => emit(const SummaryInitial());
}
