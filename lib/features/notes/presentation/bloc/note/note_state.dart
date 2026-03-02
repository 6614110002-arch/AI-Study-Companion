import 'package:equatable/equatable.dart';
import '../../../domain/entities/note.dart';

abstract class NoteState extends Equatable {
  const NoteState();

  @override
  List<Object?> get props => [];
}

// ── Initial ───────────────────────────────────
class NoteInitial extends NoteState {
  const NoteInitial();
}

// ── Loading ───────────────────────────────────
class NoteLoading extends NoteState {
  const NoteLoading();
}

// ── Loaded ────────────────────────────────────
class NotesLoaded extends NoteState {
  final List<Note> notes;
  final bool isSearching;
  final String searchQuery;

  const NotesLoaded({
    required this.notes,
    this.isSearching = false,
    this.searchQuery = '',
  });

  NotesLoaded copyWith({
    List<Note>? notes,
    bool? isSearching,
    String? searchQuery,
  }) {
    return NotesLoaded(
      notes: notes ?? this.notes,
      isSearching: isSearching ?? this.isSearching,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [notes, isSearching, searchQuery];
}

// ── Action Success ────────────────────────────
class NoteActionSuccess extends NoteState {
  final String message;
  const NoteActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

// ── Error ─────────────────────────────────────
class NoteError extends NoteState {
  final String message;
  const NoteError({required this.message});

  @override
  List<Object?> get props => [message];
}