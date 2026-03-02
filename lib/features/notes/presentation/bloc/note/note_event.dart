import 'package:equatable/equatable.dart';
import '../../../domain/entities/note.dart';

abstract class NoteEvent extends Equatable {
  const NoteEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotesEvent extends NoteEvent {
  const LoadNotesEvent();
}

class AddNoteEvent extends NoteEvent {
  final Note note;
  const AddNoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class UpdateNoteEvent extends NoteEvent {
  final Note note;
  const UpdateNoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class DeleteNoteEvent extends NoteEvent {
  final int id;
  const DeleteNoteEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class SearchNotesEvent extends NoteEvent {
  final String query;
  const SearchNotesEvent({required this.query});

  @override
  List<Object?> get props => [query];
}

class ClearSearchEvent extends NoteEvent {
  const ClearSearchEvent();
}