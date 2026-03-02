import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

// ── Network Failures ──────────────────────────
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection.'});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({super.message = 'Request timed out. Please try again.'});
}

// ── Local Database Failures ───────────────────
class DatabaseFailure extends Failure {
  const DatabaseFailure({required super.message});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

// ── ML Kit Failures ───────────────────────────
class TextRecognitionFailure extends Failure {
  const TextRecognitionFailure({super.message = 'Failed to recognize text from image.'});
}

// ── General Failures ──────────────────────────
class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message = 'An unexpected error occurred.'});
}