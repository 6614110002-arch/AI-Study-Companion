import 'package:hive/hive.dart';
import '../../../../../core/error/exceptions.dart';


abstract class NoteCacheDatasource {
  Future<String?> getCachedSummary(String cacheKey);
  Future<void> cacheSummary(String cacheKey, String summary);
  Future<void> clearCache();
}

class NoteCacheDatasourceImpl implements NoteCacheDatasource {
  final Box<String> _box;

  NoteCacheDatasourceImpl(this._box);

  // ── Cache key = noteId + content hash ─────────
  // Prevents stale cache when note content changes

  @override
  Future<String?> getCachedSummary(String cacheKey) async {
    try {
      return _box.get(cacheKey);
    } catch (e) {
      throw CacheException(message: 'Failed to get cached summary: $e');
    }
  }

  @override
  Future<void> cacheSummary(String cacheKey, String summary) async {
    try {
      await _box.put(cacheKey, summary);
    } catch (e) {
      throw CacheException(message: 'Failed to cache summary: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await _box.clear();
    } catch (e) {
      throw CacheException(message: 'Failed to clear cache: $e');
    }
  }
}