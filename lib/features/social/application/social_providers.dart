import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/user_summary.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../data/social_models.dart';
import '../data/social_repository.dart';

/// Public profile + optimistic follow toggle.
class ProfileController extends AsyncNotifier<PublicProfile> {
  ProfileController(this.userId);

  final String userId;

  SocialRepository get _repo => ref.read(socialRepositoryProvider);

  @override
  Future<PublicProfile> build() => _repo.profile(userId);

  Future<void> toggleFollow() async {
    final current = state.value;
    if (current == null) return;
    final follow = !current.followedByMe;
    state = AsyncData(_withFollow(current, follow));
    try {
      await _repo.setFollowing(userId, follow: follow);
    } catch (_) {
      state = AsyncData(current);
      rethrow;
    }
  }

  static PublicProfile _withFollow(PublicProfile p, bool follow) =>
      PublicProfile(
        id: p.id,
        displayName: p.displayName,
        bio: p.bio,
        homeCity: p.homeCity,
        avatar: p.avatar,
        isLocalExpert: p.isLocalExpert,
        expertCity: p.expertCity,
        followedByMe: follow,
        stats: UserStats(
          reviewCount: p.stats.reviewCount,
          followerCount: p.stats.followerCount + (follow ? 1 : -1),
          followingCount: p.stats.followingCount,
          likesReceived: p.stats.likesReceived,
          contributionScore: p.stats.contributionScore,
        ),
      );
}

final publicProfileProvider = AsyncNotifierProvider.autoDispose
    .family<ProfileController, PublicProfile, String>(ProfileController.new);

/// (userId, side) where side is `followers` or `following`.
typedef ConnectionsKey = ({String userId, String side});

class ConnectionsController extends PagedNotifier<UserSummary> {
  ConnectionsController(this.key);

  final ConnectionsKey key;

  @override
  Future<Paged<UserSummary>> fetch(String? cursor) => ref
      .read(socialRepositoryProvider)
      .connections(key.userId, key.side, cursor: cursor);
}

final connectionsProvider = AsyncNotifierProvider.autoDispose
    .family<ConnectionsController, PagedState<UserSummary>, ConnectionsKey>(
      ConnectionsController.new,
    );

final topReviewersProvider = FutureProvider.autoDispose<List<TopReviewer>>(
  (ref) => ref.watch(socialRepositoryProvider).topReviewers(),
);
