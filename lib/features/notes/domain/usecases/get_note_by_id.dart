import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/note.dart';
import '../repositories/note_repository.dart';

class GetNoteByIdParams {
  final int id;
  const GetNoteByIdParams({required this.id});
}

class GetNoteById extends UseCase<Note, GetNoteByIdParams> {
  final NoteRepository repository;
  GetNoteById(this.repository);

  @override
  Future<Either<Failure, Note>> call(GetNoteByIdParams params) {
    return repository.getNoteById(params.id);
  }
}