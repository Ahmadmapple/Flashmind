import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

typedef ConnectionChecker = Future<bool> Function();

Future<bool> defaultConnectionChecker() async {
  if (kIsWeb) return true;
  try {
    final result = await InternetAddress.lookup(
      'google.com',
    ).timeout(const Duration(seconds: 3));
    return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
  } on SocketException {
    return false;
  } on TimeoutException {
    return false;
  } catch (_) {
    return false;
  }
}

class ConnectivityProvider extends ChangeNotifier {
  ConnectivityProvider({
    ConnectionChecker? checker,
    this.checkInterval = const Duration(seconds: 4),
    this.backOnlineDuration = const Duration(seconds: 3),
    bool autoStart = true,
  }) : _checker = checker ?? defaultConnectionChecker {
    if (autoStart) {
      startMonitoring();
    }
  }

  final ConnectionChecker _checker;
  final Duration checkInterval;
  final Duration backOnlineDuration;

  bool _isOnline = true;
  bool _isChecking = false;
  bool _hasBeenOffline = false;
  bool _showBackOnlineBanner = false;
  bool _disposed = false;

  Timer? _pollingTimer;
  Timer? _backOnlineTimer;

  bool get isOnline => _isOnline;
  bool get isOffline => !_isOnline;
  bool get isChecking => _isChecking;
  bool get showBackOnlineBanner => _showBackOnlineBanner;

  void startMonitoring() {
    _pollingTimer?.cancel();
    unawaited(checkNow());
    _pollingTimer = Timer.periodic(checkInterval, (_) {
      unawaited(checkNow());
    });
  }

  Future<void> checkNow({bool showLoading = false}) async {
    if (_disposed || _isChecking) return;

    _isChecking = true;
    if (showLoading) {
      notifyListeners();
    }

    final online = await _checker();
    if (_disposed) return;

    _isChecking = false;

    if (online != _isOnline) {
      _isOnline = online;
      if (!online) {
        _hasBeenOffline = true;
        _backOnlineTimer?.cancel();
        _showBackOnlineBanner = false;
      } else if (_hasBeenOffline) {
        _showBackOnlineBanner = true;
        _backOnlineTimer?.cancel();
        _backOnlineTimer = Timer(backOnlineDuration, () {
          if (_disposed) return;
          _showBackOnlineBanner = false;
          notifyListeners();
        });
      }
      notifyListeners();
    } else if (showLoading) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _pollingTimer?.cancel();
    _backOnlineTimer?.cancel();
    super.dispose();
  }
}
