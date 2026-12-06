import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'review_models.dart';

class ReviewsRepository {
  ReviewsRepository(this._api);

  final ApiClient _api;

  static Review _review(Object? d) =>
      Review.fromJson(d! as Map<String, dynamic>);

  Future<Review> get(String id) => _api.get('/reviews/$id', decode: _review);

  Future<Review> create(String placeId, ReviewDraft draft) => _api.post(
    '/reviews',
    body: {'placeId': placeId, ...draft.toJson()},
    decode: _review,
  );

  Future<Review> update(String id, ReviewDraft draft) =>
      _api.patch('/reviews/$id', body: draft.toJson(), decode: _review);

  Future<void> delete(String id) => _api.delete('/reviews/$id');

  /// Returns the server's like count after the change.
  Future<int> setLiked(String id, {required bool liked}) {
    Object? count(Object? d) => (d! as Map<String, dynamic>)['likeCount'];
    return liked
        ? _api.post('/reviews/$id/like', decode: (d) => count(d)! as int)
        : _api.deleteWith('/reviews/$id/like', decode: (d) => count(d)! as int);
  }

  Future<Paged<Review>> placeReviews(
    String placeId, {
    String? cursor,
    int limit = 20,
  }) => _api.getPage(
    '/places/$placeId/reviews',
    query: {'cursor': ?cursor, 'limit': limit},
    item: Review.fromJson,
  );

  Future<Paged<Review>> userReviews(String userId, {String? cursor}) =>
      _api.getPage(
        '/users/$userId/reviews',
        query: {'cursor': ?cursor},
        item: Review.fromJson,
      );

  /// tab: `explore` (ranked) or `following` (needs sign-in).
  Future<Paged<Review>> feed(String tab, {String? cursor}) => _api.getPage(
    '/feed',
    query: {'tab': tab, 'cursor': ?cursor},
    item: Review.fromJson,
  );

  Future<Paged<Comment>> comments(String reviewId, {String? cursor}) =>
      _api.getPage(
        '/reviews/$reviewId/comments',
        query: {'cursor': ?cursor},
        item: Comment.fromJson,
      );

  Future<Comment> addComment(String reviewId, String content) => _api.post(
    '/reviews/$reviewId/comments',
    body: {'content': content},
    decode: (d) => Comment.fromJson(d! as Map<String, dynamic>),
  );

  Future<void> deleteComment(String commentId) =>
      _api.delete('/comments/$commentId');

  Future<void> report({
    required String targetType,
    required String targetId,
    required ReportReason reason,
    String? note,
  }) => _api.postNoContent(
    '/reports',
    body: {
      'targetType': targetType,
      'targetId': targetId,
      'reason': reason.name,
      if (note != null && note.isNotEmpty) 'note': note,
    },
  );
}

final reviewsRepositoryProvider = Provider<ReviewsRepository>(
  (ref) => ReviewsRepository(ref.watch(apiClientProvider)),
);
