import '../../../app/router/app_routes.dart';
import '../../../core/models/user_summary.dart';

/// Backend `Notification` (in-app inbox; the same item is pushed to devices).
class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.read,
    required this.createdAt,
    this.actor,
    this.reviewId,
    this.placeId,
  });

  final String id;

  /// `review_liked` | `review_commented` | `review_replied` | `new_follower` |
  /// `claim_approved` | `claim_rejected` | `promotion_approved` |
  /// `promotion_rejected` | `promotion_paid`.
  final String type;
  final String title;
  final String body;
  final UserSummary? actor;
  final String? reviewId;
  final String? placeId;
  final bool read;
  final DateTime createdAt;

  AppNotification markedRead() => AppNotification(
    id: id,
    type: type,
    title: title,
    body: body,
    read: true,
    createdAt: createdAt,
    actor: actor,
    reviewId: reviewId,
    placeId: placeId,
  );

  /// Where tapping it leads (null: nothing to open).
  String? get route => routeFor(
    type: type,
    reviewId: reviewId,
    placeId: placeId,
    actorId: actor?.id,
  );

  /// Shared with push payloads, which carry the same ids as strings.
  static String? routeFor({
    required String type,
    String? reviewId,
    String? placeId,
    String? actorId,
  }) => switch (type) {
    'review_liked' ||
    'review_commented' ||
    'review_replied' when reviewId != null => AppRoutes.reviewDetail(reviewId),
    'new_follower' when actorId != null => AppRoutes.userProfile(actorId),
    'claim_approved' || 'claim_rejected' => AppRoutes.business,
    'promotion_approved' || 'promotion_rejected' || 'promotion_paid'
        when placeId != null =>
      AppRoutes.businessPromotions(placeId),
    _ => null,
  };

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      AppNotification(
        id: json['id'] as String,
        type: json['type'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        actor: json['actor'] == null
            ? null
            : UserSummary.fromJson(json['actor'] as Map<String, dynamic>),
        reviewId: json['reviewId'] as String?,
        placeId: json['placeId'] as String?,
        read: json['read'] as bool? ?? false,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
