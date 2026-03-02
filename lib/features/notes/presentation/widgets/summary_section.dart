import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/summary/summary_cubit.dart';
import '../bloc/summary/summary_state.dart';

class SummarySection extends StatefulWidget {
  final String content;

  const SummarySection({super.key, required this.content});

  @override
  State<SummarySection> createState() => _SummarySectionState();
}

class _SummarySectionState extends State<SummarySection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocBuilder<SummaryCubit, SummaryState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header Row ────────────────────────
            Row(
              children: [
                Icon(Icons.auto_awesome, color: colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'AI Summary',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (state is SummaryLoaded)
                  IconButton(
                    icon: AnimatedRotation(
                      turns: _isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: const Icon(Icons.keyboard_arrow_down),
                    ),
                    onPressed: () {
                      setState(() => _isExpanded = !_isExpanded);
                    },
                  ),
              ],
            ),

            const SizedBox(height: 8),

            // ── States ────────────────────────────
            if (state is SummaryInitial)
              _SummarizeButton(content: widget.content),

            if (state is SummaryLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
              ),

            if (state is SummaryError)
              Column(
                children: [
                  Text(
                    state.message,
                    style: TextStyle(color: colorScheme.error),
                  ),
                  TextButton(
                    onPressed: () =>
                        context.read<SummaryCubit>().summarize(widget.content),
                    child: const Text('Retry'),
                  ),
                ],
              ),

            // ── Animated Summary Content ──────────
            if (state is SummaryLoaded)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                height: _isExpanded ? null : 0,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _isExpanded
                    ? Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (state.fromCache)
                              Row(
                                children: [
                                  Icon(
                                    Icons.cached,
                                    size: 12,
                                    color: colorScheme.onSurface.withOpacity(0.5),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Cached result',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color:
                                          colorScheme.onSurface.withOpacity(0.5),
                                    ),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 4),
                            Text(
                              state.summary,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

            // ── Show summary button when collapsed ─
            if (state is SummaryLoaded && !_isExpanded)
              InkWell(
                onTap: () => setState(() => _isExpanded = true),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Tap to expand summary...',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SummarizeButton extends StatelessWidget {
  final String content;
  const _SummarizeButton({required this.content});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => context.read<SummaryCubit>().summarize(content),
        icon: const Icon(Icons.auto_awesome),
        label: const Text('Summarize with AI'),
      ),
    );
  }
}