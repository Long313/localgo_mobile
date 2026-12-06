import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../data/review_models.dart';
import '../data/reviews_repository.dart';

/// One review + actions. Like / comment counters update optimistically.
class ReviewController extends AsyncNotifier<Review> {
  ReviewController(this.reviewId);

  final String reviewId;

  ReviewsRepository get _repo => ref.read(reviewsRepositoryProvider);

  @override
  Future<Review> build() => _repo.get(reviewId);

  /// Optimistic toggle; reverts and rethrows on failure.
  Future<void> toggleLike() async {
    final current = state.value;
    if (current == null) return;
    final liked = !current.likedByMe;
    state = AsyncData(
      current.copyWith(
        likedByMe: liked,
        likeCount: current.likeCount + (liked ? 1 : -1),
      ),
    );
    try {
      final count = await _repo.setLiked(reviewId, liked: liked);
      state = AsyncData(state.value!.copyWith(likeCount: count));
    } catch (_) {
      state = AsyncData(current);
      rethrow;
    }
  }

  /// Reflect a save/unsave done through the saved repository.
  void markSaved(bool saved) {
    final current = state.value;
    if (current != null) state = AsyncData(current.copyWith(savedByMe: saved));
  }

  void adjustCommentCount(int delta) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(commentCount: current.commentCount + delta),
    );
  }

  Future<void> delete() => _repo.delete(reviewId);
}

final reviewProvider = AsyncNotifierProvider.autoDispose
    .family<ReviewController, Review, String>(ReviewController.new);

/// Feed tab: `explore` or `following`.
class FeedController extends PagedNotifier<Review> {
  FeedController(this.tab);

  final String tab;

  @override
  Future<Paged<Review>> fetch(String? cursor) =>
      ref.read(reviewsRepositoryProvider).feed(tab, cursor: cursor);
}

final feedProvider = AsyncNotifierProvider.autoDispose
    .family<FeedController, PagedState<Review>, String>(FeedController.new);

class PlaceReviewsController extends PagedNotifier<Review> {
  PlaceReviewsController(this.placeId);

  final String placeId;

  @override
  Future<Paged<Review>> fetch(String? cursor) =>
      ref.read(reviewsRepositoryProvider).placeReviews(placeId, cursor: cursor);
}

final placeReviewsProvider = AsyncNotifierProvider.autoDispose
    .family<PlaceReviewsController, PagedState<Review>, String>(
      PlaceReviewsController.new,
    );

/// First few reviews for the place detail screen.
final placeReviewPreviewProvider = FutureProvider.autoDispose
    .family<List<Review>, String>(
      (ref, placeId) async =>
          (await ref
                  .watch(reviewsRepositoryProvider)
                  .placeReviews(placeId, limit: 3))
              .items,
    );

class UserReviewsController extends PagedNotifier<Review> {
  UserReviewsController(this.userId);

  final String userId;

  @override
  Future<Paged<Review>> fetch(String? cursor) =>
      ref.read(reviewsRepositoryProvider).userReviews(userId, cursor: cursor);
}

final userReviewsProvider = AsyncNotifierProvider.autoDispose
    .family<UserReviewsController, PagedState<Review>, String>(
      UserReviewsController.new,
    );

class CommentsController extends PagedNotifier<Comment> {
  CommentsController(this.reviewId);

  final String reviewId;

  @override
  Future<Paged<Comment>> fetch(String? cursor) =>
      ref.read(reviewsRepositoryProvider).comments(reviewId, cursor: cursor);

  Future<void> add(String content) async {
    final comment = await ref
        .read(reviewsRepositoryProvider)
        .addComment(reviewId, content);
    final current = state.value;
    if (current != null && !current.hasMore) {
      // Oldest-first list fully loaded: append; otherwise it will appear when paging.
      state = AsyncData(current.copyWith(items: [...current.items, comment]));
    }
    ref.read(reviewProvider(reviewId).notifier).adjustCommentCount(1);
  }

  Future<void> remove(String commentId) async {
    await ref.read(reviewsRepositoryProvider).deleteComment(commentId);
    removeWhere((c) => c.id == commentId);
    ref.read(reviewProvider(reviewId).notifier).adjustCommentCount(-1);
  }
}

final commentsProvider = AsyncNotifierProvider.autoDispose
    .family<CommentsController, PagedState<Comment>, String>(
      CommentsController.new,
    );
