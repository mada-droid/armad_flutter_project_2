import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Performance monitoring utility for tracking frame times and dropped frames
/// Only active in debug mode
class PerformanceMonitor {
  static final PerformanceMonitor _instance = PerformanceMonitor._internal();
  factory PerformanceMonitor() => _instance;
  PerformanceMonitor._internal();

  final List<Duration> _frameTimes = [];
  int _droppedFrames = 0;
  bool _isMonitoring = false;

  /// Start monitoring frame performance
  void startMonitoring() {
    if (!kDebugMode || _isMonitoring) return;

    _isMonitoring = true;
    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (final timing in timings) {
        final frameDuration = timing.totalSpan;
        _frameTimes.add(frameDuration);

        // 60 FPS = 16.67ms per frame
        // 120 FPS = 8.33ms per frame
        const targetFrameTime = Duration(milliseconds: 16);

        if (frameDuration > targetFrameTime) {
          _droppedFrames++;
          debugPrint(
            '⚠️ Dropped frame: ${frameDuration.inMilliseconds}ms '
            '(target: ${targetFrameTime.inMilliseconds}ms)',
          );
        }
      }

      // Keep only last 100 frames to prevent memory growth
      if (_frameTimes.length > 100) {
        _frameTimes.removeRange(0, _frameTimes.length - 100);
      }
    });

    debugPrint('✅ Performance monitoring started');
  }

  /// Stop monitoring
  void stopMonitoring() {
    _isMonitoring = false;
    debugPrint('🛑 Performance monitoring stopped');
  }

  /// Get average frame time in milliseconds
  double get averageFrameTime {
    if (_frameTimes.isEmpty) return 0;

    final totalMicroseconds = _frameTimes.fold<int>(
      0,
      (sum, duration) => sum + duration.inMicroseconds,
    );

    return totalMicroseconds / _frameTimes.length / 1000; // Convert to ms
  }

  /// Get current FPS
  double get currentFps {
    if (averageFrameTime == 0) return 0;
    return 1000 / averageFrameTime;
  }

  /// Get dropped frames count
  int get droppedFrames => _droppedFrames;

  /// Get total frames processed
  int get totalFrames => _frameTimes.length;

  /// Get frame drop percentage
  double get frameDropPercentage {
    if (totalFrames == 0) return 0;
    return (droppedFrames / totalFrames) * 100;
  }

  /// Reset statistics
  void reset() {
    _frameTimes.clear();
    _droppedFrames = 0;
    debugPrint('🔄 Performance stats reset');
  }

  /// Print current statistics
  void printStats() {
    if (!kDebugMode) return;

    debugPrint('''
╔════════════════════════════════════════════════════════╗
║           PERFORMANCE STATISTICS                        ║
╠════════════════════════════════════════════════════════╣
║ Average Frame Time: ${averageFrameTime.toStringAsFixed(2)}ms
║ Current FPS:        ${currentFps.toStringAsFixed(1)}
║ Dropped Frames:     $_droppedFrames / $totalFrames (${frameDropPercentage.toStringAsFixed(1)}%)
║ Target:             < 16.67ms per frame (60 FPS)
║ Status:             ${averageFrameTime < 16.67 ? '✅ GOOD' : '⚠️ NEEDS OPTIMIZATION'}
╚════════════════════════════════════════════════════════╝
    ''');
  }

  /// Check if performance is acceptable (< 5% frame drops)
  bool get isPerformanceAcceptable => frameDropPercentage < 5.0;

  /// Get performance grade (A-F)
  String get performanceGrade {
    if (frameDropPercentage < 1.0) return 'A (Excellent)';
    if (frameDropPercentage < 3.0) return 'B (Good)';
    if (frameDropPercentage < 5.0) return 'C (Acceptable)';
    if (frameDropPercentage < 10.0) return 'D (Poor)';
    return 'F (Unacceptable)';
  }
}
