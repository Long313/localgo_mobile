import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../../auth/application/auth_controller.dart';
import '../data/notification_models.dart';
import '../data/notifications_repository.dart';
import 'push_messaging.dart';

class NotificationsController extends PagedNotifier<AppNotification> {
  @override
  Future<Paged<AppNotification>> fetch(String? cursor) =>
      ref.read(notificationsRepositoryProvider).list(cursor: cursor);
}

final notificationsProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationsController,
      PagedState<AppNotification>
    >(NotificationsController.new);

/// Unread badge; 0 when signed out. Refreshed on push, resume and reads.
final unreadCountProvider = FutureProvider<int>((ref) async {
  final userId = ref.watch(currentUserProvider.select((me) => me?.id));
  if (userId == null) return 0;
  return ref.read(notificationsRepositoryProvider).unreadCount();
});

/// Marks one notification read (if needed) before opening it.
Future<void> markNotificationRead(WidgetRef ref, AppNotification n) async {
  if (n.read) return;
  ref
      .read(notificationsProvider.notifier)
      .updateWhere((x) => x.id == n.id, (x) => x.markedRead());
  try {
    await ref.read(notificationsRepositoryProvider).markRead(ids: [n.id]);
  } finally {
    ref.invalidate(unreadCountProvider);
  }
}

Future<void> markAllNotificationsRead(WidgetRef ref) async {
  await ref.read(notificationsRepositoryProvider).markRead();
  ref
      .read(notificationsProvider.notifier)
      .updateWhere((x) => !x.read, (x) => x.markedRead());
  ref.invalidate(unreadCountProvider);
}

/// Whether push can be offered on this build, and if it's already allowed.
final pushPermissionProvider = FutureProvider.autoDispose<bool>((ref) {
  final push = ref.watch(pushMessagingProvider);
  return push.available ? push.isPermitted() : Future.value(false);
});

/// Asks the OS for permission (only when the user taps "Bật thông báo") and
/// registers this device. Returns whether notifications are now allowed.
Future<bool> enablePushNotifications(WidgetRef ref) async {
  final registration = ref.read(pushRegistrationProvider);
  final granted = await ref.read(pushMessagingProvider).requestPermission();
  ref.invalidate(pushPermissionProvider);
  if (granted) await registration.register();
  return granted;
}

/// Keeps this device's push token registered for the signed-in user and
/// refreshes the inbox when a push arrives. Watched once by the app root.
class PushRegistration {
  PushRegistration(this._ref);

  final Ref _ref;
  final _subs = <StreamSubscription<Object?>>[];

  PushMessaging get _push => _ref.read(pushMessagingProvider);

  void start() {
    if (!_push.available) return;
    _ref.listen(currentUserProvider.select((me) => me?.id), (prev, next) {
      if (next != null) {
        unawaited(register());
      } else if (prev != null) {
        // Signed out: this token must stop receiving the old account's pushes.
        unawaited(_push.deleteToken().catchError((Object _) {}));
      }
    }, fireImmediately: true);
    _subs
      ..add(_push.tokenRefresh.listen((_) => unawaited(register())))
      ..add(
        _push.received.listen((_) {
          _ref
            ..invalidate(unreadCountProvider)
            ..invalidate(notificationsProvider);
        }),
      );
    _ref.onDispose(() {
      for (final s in _subs) {
        unawaited(s.cancel());
      }
    });
  }

  /// No-op unless signed in and notifications are allowed (never prompts).
  Future<void> register() async {
    try {
      if (_ref.read(currentUserProvider) == null) return;
      if (!await _push.isPermitted()) return;
      final token = await _push.token();
      if (token == null) return;
      await _ref
          .read(notificationsRepositoryProvider)
          .registerDevice(token, _push.platform);
    } catch (e) {
      debugPrint('Registering for push failed: ${e.runtimeType}');
    }
  }
}

final pushRegistrationProvider = Provider<PushRegistration>((ref) {
  final registration = PushRegistration(ref)..start();
  return registration;
});
