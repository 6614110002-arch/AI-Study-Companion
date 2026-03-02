import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/note_repository.dart';

class SummarizeNoteParams {
  final String content;
  const SummarizeNoteParams({required this.content});
}

class SummarizeNote extends UseCase<String, SummarizeNoteParams> {
  final NoteRepository repository;
  SummarizeNote(this.repository);

  @override
  Future<Either<Failure, String>> call(SummarizeNoteParams params) {
    return repository.summarizeNote(params.content);
  }
}
