import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import '../../domain/entities/note.dart';
import '../bloc/note/note_bloc.dart';
import '../bloc/note/note_event.dart';
import '../bloc/note/note_state.dart';
import '../widgets/image_picker_button.dart';
import '../../../../injection_container.dart';
import '../../../../../core/utils/constants.dart';
import '../../data/datasources/mlkit/text_recognition_datasource.dart';

@RoutePage()
class EditNotePage extends StatefulWidget {
  final int noteId;

  const EditNotePage({
    super.key,
    @PathParam('noteId') required this.noteId,
  });

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  Note? _originalNote;
  bool _isScanning = false;
  bool _initialized = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _initFromState(NotesLoaded state) {
    if (_initialized) return;
    try {
      final note = state.notes.firstWhere((n) => n.id == widget.noteId);
      _originalNote = note;
      _titleController.text = note.title;
      _contentController.text = note.content;
      _initialized = true;
    } catch (_) {}
  }

  Future<void> _onImagePicked(String imagePath) async {
    setState(() => _isScanning = true);
    try {
      final text = await sl<TextRecognitionDatasourceImpl>()
    .extractTextFromImage(imagePath);
      _contentController.text = text;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not extract text: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  void _saveNote() {
    if (!_formKey.currentState!.validate()) return;
    if (_originalNote == null) return;

    final updatedNote = _originalNote!.copyWith(
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      updatedAt: DateTime.now(),
    );

    context.read<NoteBloc>().add(UpdateNoteEvent(note: updatedNote));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NoteBloc, NoteState>(
      listener: (context, state) {
        if (state is NotesLoaded) _initFromState(state);
        if (state is NoteActionSuccess) context.router.maybePop();

        if (state is NoteError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is NotesLoaded) _initFromState(state);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Edit Note'),
            actions: [
              TextButton(
                onPressed: state is NoteLoading ? null : _saveNote,
                child: state is NoteLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save'),
              ),
            ],
          ),

          body: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.pagePadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Title Field ──────────────────
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title *',
                      prefixIcon: Icon(Icons.title),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Title is required';
                      }
                      if (value.trim().length < AppConstants.titleMinLength) {
                        return 'Title must be at least ${AppConstants.titleMinLength} characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Re-scan option ───────────────
                  Text(
                    'Re-scan from Image',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  ImagePickerButton(onImagePicked: _onImagePicked),

                  AnimatedContainer(
                    duration: AppConstants.animationDuration,
                    height: _isScanning ? 48 : 0,
                    child: _isScanning
                        ? const Row(
                            children: [
                              SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2),
                              ),
                              SizedBox(width: 8),
                              Text('Extracting text...'),
                            ],
                          )
                        : null,
                  ),

                  const SizedBox(height: 16),

                  // ── Content Field ────────────────
                  TextFormField(
                    controller: _contentController,
                    decoration: const InputDecoration(
                      labelText: 'Content *',
                      alignLabelWithHint: true,
                    ),
                    maxLines: 10,
                    minLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Content is required';
                      }
                      if (value.trim().length < AppConstants.contentMinLength) {
                        return 'Content must be at least ${AppConstants.contentMinLength} characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
