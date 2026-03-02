import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/note.dart';

abstract class NoteRepository {
  // ── CRUD ──────────────────────────────────────
  Future<Either<Failure, List<Note>>> getAllNotes();
  Future<Either<Failure, Note>> getNoteById(int id);
  Future<Either<Failure, Unit>> addNote(Note note);
  Future<Either<Failure, Unit>> updateNote(Note note);
  Future<Either<Failure, Unit>> deleteNote(int id);

  // ── Search ────────────────────────────────────
  Future<Either<Failure, List<Note>>> searchNotes(String query);

  // ── AI Summary ────────────────────────────────
  Future<Either<Failure, String>> summarizeNote(String content);
}