import 'package:equatable/equatable.dart';

abstract class SummaryState extends Equatable {
  const SummaryState();

  @override
  List<Object?> get props => [];
}

class SummaryInitial extends SummaryState {
  const SummaryInitial();
}

class SummaryLoading extends SummaryState {
  const SummaryLoading();
}

class SummaryLoaded extends SummaryState {
  final String summary;
  final bool fromCache;

  const SummaryLoaded({
    required this.summary,
    this.fromCache = false,
  });

  @override
  List<Object?> get props => [summary, fromCache];
}

class SummaryError extends SummaryState {
  final String message;
  const SummaryError({required this.message});

  @override
  List<Object?> get props => [message];
} 