import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'notification_models.dart';

/// `/notifications` inbox and `/devices` push registration.
class NotificationsRepository {
  NotificationsRepository(this._api);

  final ApiClient _api;

  Future<Paged<AppNotification>> list({String? cursor}) => _api.getPage(
    '/notifications',
    query: {'cursor': ?cursor},
    item: AppNotification.fromJson,
  );

  Future<int> unreadCount() => _api.get(
    '/notifications/unread-count',
    decode: (d) => (d! as Map<String, dynamic>)['count'] as int,
  );

  /// Marks [ids] (or everything when null) read; returns the unread count.
  Future<int> markRead({List<String>? ids}) => _api.post(
    '/notifications/read',
    body: {'ids': ?ids},
    decode: (d) => (d! as Map<String, dynamic>)['count'] as int,
  );

  Future<void> registerDevice(String token, String platform) => _api
      .putNoContent('/devices', body: {'token': token, 'platform': platform});
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => NotificationsRepository(ref.watch(apiClientProvider)),
);
