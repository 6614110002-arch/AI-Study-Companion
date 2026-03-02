import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/note_repository.dart';

class DeleteNoteParams {
  final int id;
  const DeleteNoteParams({required this.id});
}

class DeleteNote extends UseCase<Unit, DeleteNoteParams> {
  final NoteRepository repository;
  DeleteNote(this.repository);

  @override
  Future<Either<Failure, Unit>> call(DeleteNoteParams params) {
    return repository.deleteNote(params.id);
  }
}