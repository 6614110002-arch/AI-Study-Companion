import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/summary/summary_cubit.dart';
import '../bloc/summary/summary_state.dart';

class AiSummaryButton extends StatelessWidget {
  final String content;

  const AiSummaryButton({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SummaryCubit, SummaryState>(
      builder: (context, state) {
        final isLoading = state is SummaryLoading;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: isLoading
                ? null
                : () => context.read<SummaryCubit>().summarize(content),
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.auto_awesome),
            label: Text(isLoading ? 'Summarizing...' : 'Summarize with AI'),
          ),
        );
      },
    );
  }
}
