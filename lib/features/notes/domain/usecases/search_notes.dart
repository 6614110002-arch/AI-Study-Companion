import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/note.dart';
import '../repositories/note_repository.dart';

class SearchNotesParams {
  final String query;
  const SearchNotesParams({required this.query});
}

class SearchNotes extends UseCase<List<Note>, SearchNotesParams> {
  final NoteRepository repository;
  SearchNotes(this.repository);

  @override
  Future<Either<Failure, List<Note>>> call(SearchNotesParams params) {
    return repository.searchNotes(params.query);
  }
}