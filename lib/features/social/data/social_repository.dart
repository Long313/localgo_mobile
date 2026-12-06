import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/user_summary.dart';
import '../../../core/network/api_client.dart';
import 'social_models.dart';

class SocialRepository {
  SocialRepository(this._api);

  final ApiClient _api;

  Future<PublicProfile> profile(String userId) => _api.get(
    '/users/$userId',
    decode: (d) => PublicProfile.fromJson(d! as Map<String, dynamic>),
  );

  /// Returns whether the viewer now follows the user.
  Future<bool> setFollowing(String userId, {required bool follow}) {
    bool following(Object? d) =>
        (d! as Map<String, dynamic>)['following'] as bool;
    return follow
        ? _api.post('/users/$userId/follow', decode: following)
        : _api.deleteWith('/users/$userId/follow', decode: following);
  }

  /// side: `followers` or `following`.
  Future<Paged<UserSummary>> connections(
    String userId,
    String side, {
    String? cursor,
  }) => _api.getPage(
    '/users/$userId/$side',
    query: {'cursor': ?cursor},
    item: UserSummary.fromJson,
  );

  Future<List<TopReviewer>> topReviewers({int limit = 10}) => _api.get(
    '/users/top-reviewers',
    query: {'limit': limit},
    decode: (d) => (d! as List)
        .cast<Map<String, dynamic>>()
        .map(TopReviewer.fromJson)
        .toList(),
  );
}

final socialRepositoryProvider = Provider<SocialRepository>(
  (ref) => SocialRepository(ref.watch(apiClientProvider)),
);
