import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

/// Manages network connectivity state and provides real-time updates
class ConnectionManager {
  static final ConnectionManager _instance = ConnectionManager._internal();
  factory ConnectionManager() => _instance;
  ConnectionManager._internal();

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();

  Stream<bool> get connectionStream => _connectionController.stream;
  bool _isConnected = true;
  ConnectivityResult _currentResult = ConnectivityResult.none;

  /// Initialize connection monitoring
  void init() {
    // Check initial connection status
    _connectivity.checkConnectivity().then((result) {
      _handleConnectivityChange(result);
    });

    // Listen for connectivity changes
    _connectivity.onConnectivityChanged.listen((result) {
      _handleConnectivityChange(result);
    });

    debugPrint('✅ Connection Manager initialized');
  }

  void _handleConnectivityChange(ConnectivityResult result) {
    final wasConnected = _isConnected;
    _currentResult = result;
    _isConnected = result != ConnectivityResult.none;

    // Notify listeners only if state changed
    if (wasConnected != _isConnected) {
      _connectionController.add(_isConnected);

      if (_isConnected) {
        debugPrint('🌐 Connection restored: ${result.name}');
      } else {
        debugPrint('📵 Connection lost');
      }
    }
  }

  /// Check if device is currently connected
  bool get isConnected => _isConnected;

  /// Get current connection type
  ConnectivityResult get connectionType => _currentResult;

  /// Get connection type as human-readable string
  String get connectionTypeString {
    switch (_currentResult) {
      case ConnectivityResult.wifi:
        return 'WiFi';
      case ConnectivityResult.mobile:
        return 'Mobile Data';
      case ConnectivityResult.ethernet:
        return 'Ethernet';
      case ConnectivityResult.bluetooth:
        return 'Bluetooth';
      case ConnectivityResult.vpn:
        return 'VPN';
      case ConnectivityResult.other:
        return 'Other';
      case ConnectivityResult.none:
        return 'No Connection';
    }
  }

  /// Check if connection is fast (WiFi or Ethernet)
  bool get isFastConnection =>
      _currentResult == ConnectivityResult.wifi ||
      _currentResult == ConnectivityResult.ethernet;

  /// Check if on metered connection (mobile data)
  bool get isMeteredConnection => _currentResult == ConnectivityResult.mobile;

  /// Wait for connection to be restored
  Future<bool> waitForConnection({Duration timeout = const Duration(seconds: 30)}) async {
    if (_isConnected) return true;

    final completer = Completer<bool>();
    late StreamSubscription subscription;

    subscription = connectionStream.listen((isConnected) {
      if (isConnected) {
        subscription.cancel();
        completer.complete(true);
      }
    });

    // Timeout
    Future.delayed(timeout, () {
      if (!completer.isCompleted) {
        subscription.cancel();
        completer.complete(false);
      }
    });

    return completer.future;
  }

  /// Dispose resources
  void dispose() {
    _connectionController.close();
  }
}
