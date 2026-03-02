import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/note.dart';
import '../repositories/note_repository.dart';

class UpdateNoteParams {
  final Note note;
  const UpdateNoteParams({required this.note});
}

class UpdateNote extends UseCase<Unit, UpdateNoteParams> {
  final NoteRepository repository;
  UpdateNote(this.repository);

  @override
  Future<Either<Failure, Unit>> call(UpdateNoteParams params) {
    return repository.updateNote(params.note);
  }
}