import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/note.dart';

part 'note_model.g.dart';

@JsonSerializable()
class NoteModel extends Note {
  const NoteModel({
    super.id,
    required super.title,
    required super.content,
    super.extractedText,
    super.summary,
    required super.createdAt,
    required super.updatedAt,
  });

  // ── From SQLite Map ───────────────────────────
  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      extractedText: map['extracted_text'] as String?,
      summary: map['summary'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // ── To SQLite Map ─────────────────────────────
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'content': content,
      'extracted_text': extractedText,
      'summary': summary,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // ── From JSON (API response) ──────────────────
  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoteModelToJson(this);

  // ── From Entity ───────────────────────────────
  factory NoteModel.fromEntity(Note note) {
    return NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      extractedText: note.extractedText,
      summary: note.summary,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
    );
  }
}