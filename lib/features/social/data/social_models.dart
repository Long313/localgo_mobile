import '../../../core/models/media_ref.dart';
import '../../../core/models/user_summary.dart';

class UserStats {
  const UserStats({
    required this.reviewCount,
    required this.followerCount,
    required this.followingCount,
    required this.likesReceived,
    required this.contributionScore,
  });

  final int reviewCount;
  final int followerCount;
  final int followingCount;
  final int likesReceived;

  /// Quality-weighted (photos, detail, likes, comments) — see backend docs.
  final int contributionScore;

  factory UserStats.fromJson(Map<String, dynamic> json) => UserStats(
    reviewCount: json['reviewCount'] as int,
    followerCount: json['followerCount'] as int,
    followingCount: json['followingCount'] as int,
    likesReceived: json['likesReceived'] as int,
    contributionScore: json['contributionScore'] as int,
  );
}

/// Backend `PublicProfileDto`.
class PublicProfile {
  const PublicProfile({
    required this.id,
    required this.displayName,
    required this.bio,
    required this.homeCity,
    required this.avatar,
    required this.isLocalExpert,
    required this.expertCity,
    required this.stats,
    required this.followedByMe,
  });

  final String id;
  final String displayName;
  final String? bio;
  final String? homeCity;
  final MediaRef? avatar;
  final bool isLocalExpert;
  final String? expertCity;
  final UserStats stats;
  final bool followedByMe;

  factory PublicProfile.fromJson(Map<String, dynamic> json) => PublicProfile(
    id: json['id'] as String,
    displayName: json['displayName'] as String,
    bio: json['bio'] as String?,
    homeCity: json['homeCity'] as String?,
    avatar: MediaRef.fromJsonOrNull(json['avatar']),
    isLocalExpert: json['isLocalExpert'] as bool? ?? false,
    expertCity: json['expertCity'] as String?,
    stats: UserStats.fromJson(json['stats'] as Map<String, dynamic>),
    followedByMe: json['followedByMe'] as bool? ?? false,
  );
}

class TopReviewer {
  const TopReviewer({
    required this.user,
    required this.contributionScore,
    required this.reviewCount,
  });

  final UserSummary user;
  final int contributionScore;
  final int reviewCount;

  factory TopReviewer.fromJson(Map<String, dynamic> json) => TopReviewer(
    user: UserSummary.fromJson(json['user'] as Map<String, dynamic>),
    contributionScore: json['contributionScore'] as int,
    reviewCount: json['reviewCount'] as int,
  );
}
