import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/note.dart';
import '../repositories/note_repository.dart';

class AddNoteParams {
  final Note note;
  const AddNoteParams({required this.note});
}

class AddNote extends UseCase<Unit, AddNoteParams> {
  final NoteRepository repository;
  AddNote(this.repository);

  @override
  Future<Either<Failure, Unit>> call(AddNoteParams params) {
    return repository.addNote(params.note);
  }
}