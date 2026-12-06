import '../../../core/models/media_ref.dart';
import '../../../core/models/tag.dart';
import '../../../core/models/user_summary.dart';
import '../../../l10n/l10n.dart';

/// Minimal place info attached to a review (backend `PlaceRefDto`).
class PlaceRef {
  const PlaceRef({
    required this.id,
    required this.name,
    required this.city,
    this.coverImage,
  });

  final String id;
  final String name;
  final String city;
  final MediaRef? coverImage;

  factory PlaceRef.fromJson(Map<String, dynamic> json) => PlaceRef(
    id: json['id'] as String,
    name: json['name'] as String,
    city: json['city'] as String,
    coverImage: MediaRef.fromJsonOrNull(json['coverImage']),
  );
}

/// The place's public answer to a review (backend `OwnerReplyDto`).
/// Shown as "Phản hồi từ chủ địa điểm"; the replying manager isn't exposed.
class OwnerReply {
  const OwnerReply({
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;

  static OwnerReply? fromJsonOrNull(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    return OwnerReply(
      content: json['content'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}

/// Backend `ReviewDto`.
class Review {
  const Review({
    required this.id,
    required this.rating,
    required this.title,
    required this.content,
    required this.visitedOn,
    required this.status,
    required this.likeCount,
    required this.commentCount,
    required this.likedByMe,
    this.savedByMe = false,
    required this.isEdited,
    required this.author,
    required this.place,
    required this.images,
    required this.tags,
    this.ownerReply,
    required this.createdAt,
  });

  final String id;
  final int rating;
  final String? title;
  final String content;

  /// YYYY-MM-DD or null.
  final String? visitedOn;

  /// `published` or `hidden` (hidden is only visible to the author/admin).
  final String status;
  final int likeCount;
  final int commentCount;
  final bool likedByMe;
  final bool savedByMe;
  final bool isEdited;
  final UserSummary author;
  final PlaceRef place;
  final List<MediaRef> images;
  final List<Tag> tags;
  final OwnerReply? ownerReply;
  final DateTime createdAt;

  Review copyWith({
    int? likeCount,
    bool? likedByMe,
    int? commentCount,
    bool? savedByMe,
    OwnerReply? ownerReply,
    bool clearReply = false,
  }) => Review(
    id: id,
    rating: rating,
    title: title,
    content: content,
    visitedOn: visitedOn,
    status: status,
    likeCount: likeCount ?? this.likeCount,
    commentCount: commentCount ?? this.commentCount,
    likedByMe: likedByMe ?? this.likedByMe,
    savedByMe: savedByMe ?? this.savedByMe,
    isEdited: isEdited,
    author: author,
    place: place,
    images: images,
    tags: tags,
    ownerReply: clearReply ? null : (ownerReply ?? this.ownerReply),
    createdAt: createdAt,
  );

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'] as String,
    rating: json['rating'] as int,
    title: json['title'] as String?,
    content: json['content'] as String,
    visitedOn: json['visitedOn'] as String?,
    status: json['status'] as String,
    likeCount: json['likeCount'] as int,
    commentCount: json['commentCount'] as int,
    likedByMe: json['likedByMe'] as bool? ?? false,
    savedByMe: json['savedByMe'] as bool? ?? false,
    isEdited: json['isEdited'] as bool? ?? false,
    author: UserSummary.fromJson(json['author'] as Map<String, dynamic>),
    place: PlaceRef.fromJson(json['place'] as Map<String, dynamic>),
    images: (json['images'] as List? ?? const [])
        .map((e) => MediaRef.fromJsonOrNull(e)!)
        .toList(),
    tags: Tag.listFrom(json['tags']),
    ownerReply: OwnerReply.fromJsonOrNull(json['ownerReply']),
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}

/// Backend `CommentDto`.
class Comment {
  const Comment({
    required this.id,
    required this.content,
    required this.author,
    required this.createdAt,
  });

  final String id;
  final String content;
  final UserSummary author;
  final DateTime createdAt;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    id: json['id'] as String,
    content: json['content'] as String,
    author: UserSummary.fromJson(json['author'] as Map<String, dynamic>),
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}

/// Input for create / update. Null fields are omitted on update.
class ReviewDraft {
  const ReviewDraft({
    required this.rating,
    required this.content,
    this.title,
    this.visitedOn,
    this.tagIds = const [],
    this.imageIds = const [],
  });

  final int rating;
  final String content;
  final String? title;
  final String? visitedOn;
  final List<String> tagIds;
  final List<String> imageIds;

  Map<String, Object?> toJson() => {
    'rating': rating,
    'content': content,
    'title': (title?.isEmpty ?? true) ? null : title,
    'visitedOn': visitedOn,
    'tagIds': tagIds,
    'imageIds': imageIds,
  };
}

/// Backend report reasons.
enum ReportReason {
  spam,
  fake,
  offensive,
  inappropriate,
  other;

  String get label => switch (this) {
    spam => l10n.reportSpam,
    fake => l10n.reportFake,
    offensive => l10n.reportOffensive,
    inappropriate => l10n.reportInappropriate,
    other => l10n.reportOther,
  };
}
