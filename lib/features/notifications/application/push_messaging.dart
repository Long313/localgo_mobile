import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Push delivery (Firebase Cloud Messaging) behind an interface, so the app
/// runs without Firebase configured and tests use a fake.
abstract class PushMessaging {
  /// False when Firebase isn't configured for this build.
  bool get available;

  /// `android` | `ios`.
  String get platform;

  /// Whether the user already allowed notifications (never prompts).
  Future<bool> isPermitted();

  /// Shows the system prompt (Android 13+ / iOS). Returns the decision.
  Future<bool> requestPermission();

  Future<String?> token();
  Stream<String> get tokenRefresh;

  /// Invalidates this device's token (on sign-out): pushes to it stop.
  Future<void> deleteToken();

  /// Data of a notification the user tapped (app in background or closed).
  Stream<Map<String, String>> get opened;

  /// A notification arrived while the app was open.
  Stream<Map<String, String>> get received;
}

class DisabledPushMessaging implements PushMessaging {
  const DisabledPushMessaging();

  @override
  bool get available => false;
  @override
  String get platform =>
      defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android';
  @override
  Future<bool> isPermitted() async => false;
  @override
  Future<bool> requestPermission() async => false;
  @override
  Future<String?> token() async => null;
  @override
  Stream<String> get tokenRefresh => const Stream.empty();
  @override
  Future<void> deleteToken() async {}
  @override
  Stream<Map<String, String>> get opened => const Stream.empty();
  @override
  Stream<Map<String, String>> get received => const Stream.empty();
}

/// Firebase project values from `--dart-define` (public app identifiers, not
/// secrets). Missing values ⇒ push is off and the inbox still works.
class FirebaseConfig {
  static const apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
  static const senderId = String.fromEnvironment('FIREBASE_SENDER_ID');
  static const androidAppId = String.fromEnvironment('FIREBASE_ANDROID_APP_ID');
  static const iosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');

  static FirebaseOptions? options() {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    final appId = ios ? iosAppId : androidAppId;
    if ([apiKey, projectId, senderId, appId].any((v) => v.isEmpty)) {
      return null;
    }
    return FirebaseOptions(
      apiKey: apiKey,
      appId: appId,
      messagingSenderId: senderId,
      projectId: projectId,
      iosBundleId: ios ? 'com.xuanlong.localgo' : null,
    );
  }
}

/// Uses the classic FCM registration token (`getToken`), the target the
/// backend's HTTP v1 `messages:send` call expects. firebase_messaging 17
/// deprecates it in favour of Installation-ID registration; switch when the
/// backend moves to that send target.
class FirebasePushMessaging implements PushMessaging {
  FirebasePushMessaging._(this._fcm);

  final FirebaseMessaging _fcm;
  final _opened = StreamController<Map<String, String>>.broadcast();

  /// Initializes Firebase; falls back to [DisabledPushMessaging] when it is
  /// not configured or fails (push is never required to use the app).
  static Future<PushMessaging> initialize() async {
    final options = FirebaseConfig.options();
    if (options == null || kIsWeb) return const DisabledPushMessaging();
    try {
      await Firebase.initializeApp(options: options);
      final push = FirebasePushMessaging._(FirebaseMessaging.instance);
      // Shown by the system even in the foreground on iOS.
      await push._fcm.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
      FirebaseMessaging.onMessageOpenedApp.listen(
        (m) => push._opened.add(_data(m)),
      );
      final initial = await push._fcm.getInitialMessage();
      if (initial != null) {
        // Delivered after the router exists.
        scheduleMicrotask(() => push._opened.add(_data(initial)));
      }
      return push;
    } catch (e) {
      debugPrint('Push notifications unavailable: ${e.runtimeType}');
      return const DisabledPushMessaging();
    }
  }

  static Map<String, String> _data(RemoteMessage m) =>
      m.data.map((k, v) => MapEntry(k, '$v'));

  static bool _granted(NotificationSettings s) =>
      s.authorizationStatus == AuthorizationStatus.authorized ||
      s.authorizationStatus == AuthorizationStatus.provisional;

  @override
  bool get available => true;
  @override
  String get platform =>
      defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android';
  @override
  Future<bool> isPermitted() async =>
      _granted(await _fcm.getNotificationSettings());
  @override
  Future<bool> requestPermission() async =>
      _granted(await _fcm.requestPermission());
  @override
  Future<String?> token() async {
    try {
      // ignore: deprecated_member_use
      return await _fcm.getToken();
    } catch (e) {
      // e.g. iOS simulator without APNs.
      debugPrint('No push token: ${e.runtimeType}');
      return null;
    }
  }

  @override
  // ignore: deprecated_member_use
  Stream<String> get tokenRefresh => _fcm.onTokenRefresh;
  @override
  // ignore: deprecated_member_use
  Future<void> deleteToken() => _fcm.deleteToken();
  @override
  Stream<Map<String, String>> get opened => _opened.stream;
  @override
  Stream<Map<String, String>> get received =>
      FirebaseMessaging.onMessage.map(_data);
}

/// Overridden in `main()` with the initialized implementation.
final pushMessagingProvider = Provider<PushMessaging>(
  (ref) => const DisabledPushMessaging(),
);
