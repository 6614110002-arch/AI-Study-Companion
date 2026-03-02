import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/cache/note_cache_datasource.dart';
import '../datasources/local/note_local_datasource.dart';
import '../datasources/remote/llm_remote_datasource.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDatasource localDatasource;
  final LlmRemoteDatasource remoteDatasource;
  final NoteCacheDatasource cacheDatasource;

  NoteRepositoryImpl({
    required this.localDatasource,
    required this.remoteDatasource,
    required this.cacheDatasource,
  });

  // ── Get All Notes ─────────────────────────────
  @override
  Future<Either<Failure, List<Note>>> getAllNotes() async {
    try {
      final notes = await localDatasource.getAllNotes();
      return Right(notes);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Get Note By Id ────────────────────────────
  @override
  Future<Either<Failure, Note>> getNoteById(int id) async {
    try {
      final note = await localDatasource.getNoteById(id);
      return Right(note);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Add Note ──────────────────────────────────
  @override
  Future<Either<Failure, Unit>> addNote(Note note) async {
    try {
      await localDatasource.insertNote(NoteModel.fromEntity(note));
      return const Right(unit);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Update Note ───────────────────────────────
  @override
  Future<Either<Failure, Unit>> updateNote(Note note) async {
    try {
      await localDatasource.updateNote(NoteModel.fromEntity(note));
      return const Right(unit);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Delete Note ───────────────────────────────
  @override
  Future<Either<Failure, Unit>> deleteNote(int id) async {
    try {
      await localDatasource.deleteNote(id);
      return const Right(unit);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Search Notes ──────────────────────────────
  @override
  Future<Either<Failure, List<Note>>> searchNotes(String query) async {
    try {
      final notes = await localDatasource.searchNotes(query);
      return Right(notes);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  // ── Summarize Note (with Hive cache) ──────────
  @override
  Future<Either<Failure, String>> summarizeNote(String content) async {
    // Generate cache key from content hash
    final cacheKey = 'summary_${content.hashCode}';

    try {
      // 1. Check cache first
      final cached = await cacheDatasource.getCachedSummary(cacheKey);
      if (cached != null) return Right(cached);

      // 2. Call LLM API
      final summary = await remoteDatasource.summarizeText(content);

      // 3. Save to cache
      await cacheDatasource.cacheSummary(cacheKey, summary);

      return Right(summary);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}