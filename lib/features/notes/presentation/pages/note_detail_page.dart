import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import '../../domain/entities/note.dart';
import '../bloc/note/note_bloc.dart';
import '../bloc/note/note_event.dart';
import '../bloc/note/note_state.dart';
import '../bloc/summary/summary_cubit.dart';
import '../widgets/summary_section.dart';
import '../../../../injection_container.dart';
import '../../../../../app_router.dart';
import '../../../../../core/utils/constants.dart';
import 'package:intl/intl.dart';

@RoutePage()
class NoteDetailPage extends StatelessWidget {
  final int noteId;

  const NoteDetailPage({super.key, @PathParam('noteId') required this.noteId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SummaryCubit(summarizeNote: sl()),
      child: BlocBuilder<NoteBloc, NoteState>(
        builder: (context, state) {
          Note? note;
          if (state is NotesLoaded) {
            try {
              note = state.notes.firstWhere((n) => n.id == noteId);
            } catch (_) {
              note = null;
            }
          }

          if (note == null) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: Text('Note not found.')),
            );
          }

          return _NoteDetailView(note: note);
        },
      ),
    );
  }
}

class _NoteDetailView extends StatelessWidget {
  final Note note;
  const _NoteDetailView({required this.note});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      // ── Hero wraps the entire scaffold body ────
      body: Hero(
        tag: 'note_${note.id}',
        flightShuttleBuilder: (_, animation, __, ___, ____) {
          return Material(
            color: colorScheme.surface,
            child: Center(
              child: CircularProgressIndicator(
                value: animation.value,
              ),
            ),
          );
        },
        child: Material(
          child: CustomScrollView(
            slivers: [
              // ── App Bar ──────────────────────────
              SliverAppBar(
                expandedHeight: 120,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    note.title,
                    style: const TextStyle(fontSize: 16),
                  ),
                  titlePadding: const EdgeInsets.only(left: 56, bottom: 16),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => context.router.push(
                      EditNoteRoute(noteId: note.id!),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete_outline, color: colorScheme.error),
                    onPressed: () => _showDeleteDialog(context),
                  ),
                ],
              ),

              SliverPadding(
                padding: const EdgeInsets.all(AppConstants.pagePadding),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // ── Metadata ─────────────────────
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 14,
                            color: colorScheme.onSurface.withOpacity(0.5)),
                        const SizedBox(width: 4),
                        Text(
                          'Updated ${DateFormat('MMM d, yyyy · HH:mm').format(note.updatedAt)}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurface.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Content ───────────────────────
                    Text(
                      'Notes',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      note.content,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                      ),
                    ),

                    // ── Extracted Text ────────────────
                    if (note.extractedText != null) ...[
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),
                      Text(
                        'Scanned Text',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer
                              .withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          note.extractedText!,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 16),

                    // ── AI Summary Section ─────────────
                    SummarySection(content: note.content),

                    const SizedBox(height: 32),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              context.read<NoteBloc>().add(DeleteNoteEvent(id: note.id!));
              Navigator.pop(ctx);
              context.router.popUntilRoot();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}