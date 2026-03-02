import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../../domain/usecases/add_note.dart';
import '../../../domain/usecases/delete_note.dart';
import '../../../domain/usecases/get_all_notes.dart';
import '../../../domain/usecases/search_notes.dart';
import '../../../domain/usecases/update_note.dart';
import 'note_event.dart';
import 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetAllNotes getAllNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;
  final SearchNotes searchNotes;

  NoteBloc({
    required this.getAllNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
    required this.searchNotes,
  }) : super(const NoteInitial()) {
    on<LoadNotesEvent>(_onLoadNotes);
    on<AddNoteEvent>(_onAddNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
    on<SearchNotesEvent>(_onSearchNotes);
    on<ClearSearchEvent>(_onClearSearch);
  }

  // ── Load All Notes ────────────────────────────
  Future<void> _onLoadNotes(
    LoadNotesEvent event,
    Emitter<NoteState> emit,
  ) async {
    emit(const NoteLoading());
    final result = await getAllNotes(const NoParams());
    result.fold(
      (failure) => emit(NoteError(message: failure.message)),
      (notes) => emit(NotesLoaded(notes: notes)),
    );
  }

  // ── Add Note ──────────────────────────────────
Future<void> _onAddNote(
  AddNoteEvent event,
  Emitter<NoteState> emit,
) async {
  emit(const NoteLoading());
  final result = await addNote(AddNoteParams(note: event.note));
  await result.fold(
    (failure) async => emit(NoteError(message: failure.message)),
    (_) async {
      emit(const NoteActionSuccess(message: 'Note saved successfully!'));
      final notesResult = await getAllNotes(const NoParams());
      notesResult.fold(
        (failure) => emit(NoteError(message: failure.message)),
        (notes) => emit(NotesLoaded(notes: notes)),
      );
    },
  );
}

// ── Update Note ───────────────────────────────
Future<void> _onUpdateNote(
  UpdateNoteEvent event,
  Emitter<NoteState> emit,
) async {
  emit(const NoteLoading());
  final result = await updateNote(UpdateNoteParams(note: event.note));
  await result.fold(
    (failure) async => emit(NoteError(message: failure.message)),
    (_) async {
      emit(const NoteActionSuccess(message: 'Note updated successfully!'));
      final notesResult = await getAllNotes(const NoParams());
      notesResult.fold(
        (failure) => emit(NoteError(message: failure.message)),
        (notes) => emit(NotesLoaded(notes: notes)),
      );
    },
  );
}

// ── Delete Note ───────────────────────────────
Future<void> _onDeleteNote(
  DeleteNoteEvent event,
  Emitter<NoteState> emit,
) async {
  final result = await deleteNote(DeleteNoteParams(id: event.id));
  await result.fold(
    (failure) async => emit(NoteError(message: failure.message)),
    (_) async {
      emit(const NoteActionSuccess(message: 'Note deleted.'));
      final notesResult = await getAllNotes(const NoParams());
      notesResult.fold(
        (failure) => emit(NoteError(message: failure.message)),
        (notes) => emit(NotesLoaded(notes: notes)),
      );
    },
  );
}

  // ── Search Notes ──────────────────────────────
  Future<void> _onSearchNotes(
    SearchNotesEvent event,
    Emitter<NoteState> emit,
  ) async {
    final result = await searchNotes(SearchNotesParams(query: event.query));
    result.fold(
      (failure) => emit(NoteError(message: failure.message)),
      (notes) => emit(NotesLoaded(
        notes: notes,
        isSearching: true,
        searchQuery: event.query,
      )),
    );
  }

  // ── Clear Search ──────────────────────────────
  Future<void> _onClearSearch(
    ClearSearchEvent event,
    Emitter<NoteState> emit,
  ) async {
    final result = await getAllNotes(const NoParams());
    result.fold(
      (failure) => emit(NoteError(message: failure.message)),
      (notes) => emit(NotesLoaded(notes: notes)),
    );
  }
}