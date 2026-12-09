import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

typedef PushTokenCallback = Future<void> Function(String token);

/// Owns the Firebase connection and the device token.
///
/// Everything here is best effort: if Firebase is missing or the phone has no
/// Google Play services the rest of the app keeps working without push.
class PushService {
  PushService._();

  static final PushService instance = PushService._();

  bool _initialized = false;
  bool _available = false;
  String? _token;

  PushTokenCallback? _tokenSync;
  void Function(RemoteMessage message)? _onForeground;
  VoidCallback? _onNotificationTap;
  bool _pendingTap = false;

  /// Kept alive for the whole app lifetime, so nothing is disposed early.
  final List<StreamSubscription<Object?>> _subscriptions =
      <StreamSubscription<Object?>>[];

  /// True when Firebase started and the phone can receive push messages.
  bool get isAvailable => _available;

  String? get token => _token;

  /// Starts Firebase once. Safe to call more than once.
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    try {
      await Firebase.initializeApp();

      final messaging = FirebaseMessaging.instance;

      await messaging.setForegroundNotificationPresentationOptions(
        alert: false,
        badge: true,
        sound: false,
      );

      // The token APIs are deprecated in favour of the newer FID registration
      // API, which cannot be used as a `message.token` target yet.
      // ignore: deprecated_member_use
      _subscriptions.add(messaging.onTokenRefresh.listen(_handleToken));

      _subscriptions.add(
        FirebaseMessaging.onMessage.listen((message) {
          _onForeground?.call(message);
        }),
      );
      _subscriptions.add(
        FirebaseMessaging.onMessageOpenedApp.listen(_handleTap),
      );

      final initial = await messaging.getInitialMessage();
      if (initial != null) {
        _handleTap(initial);
      }

      _available = true;
    } catch (error, stackTrace) {
      _available = false;
      debugPrint('Push notifications are unavailable: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Sends the current token to the server and remembers how to refresh it.
  Future<void> registerDevice(PushTokenCallback register) async {
    _tokenSync = register;

    if (_available) {
      try {
        // Android 13+ shows the "allow notifications" dialog here, after the
        // student is already inside the app.
        await FirebaseMessaging.instance.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
      } catch (error) {
        debugPrint('Could not request notification permission: $error');
      }
    }

    final token = await _currentToken();
    if (token == null || token.isEmpty) return;

    try {
      await register(token);
    } catch (error) {
      debugPrint('Could not register the push token: $error');
    }
  }

  /// Removes the token from the server before the session ends.
  Future<void> unregisterDevice(PushTokenCallback unregister) async {
    final token = _token;
    _tokenSync = null;

    if (token == null || token.isEmpty) return;

    try {
      await unregister(token);
    } catch (error) {
      debugPrint('Could not unregister the push token: $error');
    }
  }

  /// Called for every notification received while the app is open.
  set onForegroundMessage(void Function(RemoteMessage message)? handler) {
    _onForeground = handler;
  }

  /// Called when the student taps a notification (background or closed app).
  set onNotificationTap(VoidCallback? handler) {
    _onNotificationTap = handler;

    if (handler != null && _pendingTap) {
      _pendingTap = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => handler());
    }
  }

  void clearHandlers() {
    _onForeground = null;
    _onNotificationTap = null;
  }

  Future<String?> _currentToken() async {
    if (!_available) return _token;

    try {
      // ignore: deprecated_member_use
      _token = await FirebaseMessaging.instance.getToken();
    } catch (error) {
      debugPrint('Could not read the push token: $error');
    }

    return _token;
  }

  Future<void> _handleToken(String token) async {
    _token = token;

    final sync = _tokenSync;
    if (sync == null) return;

    try {
      await sync(token);
    } catch (error) {
      debugPrint('Could not refresh the push token: $error');
    }
  }

  void _handleTap(RemoteMessage message) {
    final handler = _onNotificationTap;

    if (handler == null) {
      _pendingTap = true;
      return;
    }

    handler();
  }
}
