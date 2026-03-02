// ── Network Exceptions ────────────────────────
class NetworkException implements Exception {
  final String message;
  const NetworkException({this.message = 'No internet connection.'});
}

class ServerException implements Exception {
  final String message;
  const ServerException({required this.message});
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException({this.message = 'Request timed out.'});
}

// ── Local Database Exceptions ─────────────────
class DatabaseException implements Exception {
  final String message;
  const DatabaseException({required this.message});
}

class CacheException implements Exception {
  final String message;
  const CacheException({required this.message});
}

// ── ML Kit Exceptions ─────────────────────────
class TextRecognitionException implements Exception {
  final String message;
  const TextRecognitionException({
    this.message = 'Failed to recognize text from image.',
  });
}