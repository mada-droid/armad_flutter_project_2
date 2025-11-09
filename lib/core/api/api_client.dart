import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';
import 'api_constants.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

class ApiClient {
  late final Dio _dio;
  static CacheStore? _cacheStore;

  ApiClient() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15), // Reduced for faster failures
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _initializeInterceptors();
  }

  Future<void> _initializeInterceptors() async {
    // Initialize cache store if not already done
    if (_cacheStore == null) {
      try {
        final appDir = await getApplicationDocumentsDirectory();
        _cacheStore = HiveCacheStore(
          '${appDir.path}/api_cache',
          hiveBoxName: 'api_cache',
        );
      } catch (e) {
        debugPrint('Failed to initialize cache store: $e');
        // Fall back to memory cache
        _cacheStore = MemCacheStore();
      }
    }

    // Cache interceptor for GET requests (PERFORMANCE BOOST)
    _dio.interceptors.add(DioCacheInterceptor(
      options: CacheOptions(
        store: _cacheStore!,
        maxStale: const Duration(days: 7), // Cache valid for 7 days
        policy: CachePolicy.request, // Use cache if available
        hitCacheOnErrorExcept: [401, 403], // Use cache on network errors except auth
        priority: CachePriority.high,
        cipher: null,
        keyBuilder: CacheOptions.defaultCacheKeyBuilder,
        allowPostMethod: false, // Only cache GET requests
      ),
    ));

    // Auth interceptor (must be after cache for proper token handling)
    _dio.interceptors.add(AuthInterceptor());

    // Logging interceptor (only in debug mode)
    if (kDebugMode) {
      _dio.interceptors.add(LoggingInterceptor());
    }
  }

  Dio get dio => _dio;

  /// Clear all cached data
  Future<void> clearCache() async {
    try {
      await _cacheStore?.clean();
    } catch (e) {
      debugPrint('Failed to clear cache: $e');
    }
  }

  /// Clear cache for specific key
  Future<void> clearCacheForKey(String key) async {
    try {
      await _cacheStore?.delete(key);
    } catch (e) {
      debugPrint('Failed to clear cache for key $key: $e');
    }
  }
}