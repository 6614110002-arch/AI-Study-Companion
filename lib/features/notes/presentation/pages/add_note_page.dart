import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import '../../domain/entities/note.dart';
import '../bloc/note/note_bloc.dart';
import '../bloc/note/note_event.dart';
import '../bloc/note/note_state.dart';
import '../bloc/summary/summary_cubit.dart';
import '../widgets/ai_summary_button.dart';
import '../widgets/image_picker_button.dart';
import '../../../../injection_container.dart';
import '../../../../../core/utils/constants.dart';
import '../../data/datasources/mlkit/text_recognition_datasource.dart';

@RoutePage()
class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isScanning = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _onImagePicked(String imagePath) async {
  // ── ML Kit only works on Android/iOS ──────────
  if (kIsWeb || Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Text scanning is only available on Android/iOS. You can type content manually.'),
      ),
    );
    return;
  }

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

    final now = DateTime.now();
    final note = Note(
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdAt: now,
      updatedAt: now,
    );

    context.read<NoteBloc>().add(AddNoteEvent(note: note));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NoteBloc, NoteState>(
      listener: (context, state) {
        if (state is NoteActionSuccess) {
          context.router.maybePop();
        }
        if (state is NoteError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('New Note'),
          actions: [
            BlocBuilder<NoteBloc, NoteState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: state is NoteLoading ? null : _saveNote,
                  child: state is NoteLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save'),
                );
              },
            ),
          ],
        ),

        body: BlocProvider(
          create: (_) => SummaryCubit(summarizeNote: sl()),
          child: SingleChildScrollView(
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
                      hintText: 'Enter note title',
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
                      if (value.trim().length > AppConstants.titleMaxLength) {
                        return 'Title must be less than ${AppConstants.titleMaxLength} characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Image Picker ─────────────────
                  Text(
                    'Scan Text from Image',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  ImagePickerButton(onImagePicked: _onImagePicked),

                  // ── Scanning indicator ───────────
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
                              Text('Extracting text from image...'),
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
                      hintText: 'Write your notes here...',
                      alignLabelWithHint: true,
                    ),
                    maxLines: 10,
                    minLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Content is required';
                      }
                     if (value.trim().length < AppConstants.contentMinLength) {  // ← add < here
                        return 'Content must be at least ${AppConstants.contentMinLength} characters';
  }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── AI Summary Button ────────────
                  AiSummaryButton(
                    content: _contentController.text,
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}