import 'media_ref.dart';

/// Author info shown next to content (backend `UserSummaryDto`).
class UserSummary {
  const UserSummary({
    required this.id,
    required this.displayName,
    required this.avatar,
    required this.isLocalExpert,
  });

  final String id;
  final String displayName;
  final MediaRef? avatar;
  final bool isLocalExpert;

  factory UserSummary.fromJson(Map<String, dynamic> json) => UserSummary(
    id: json['id'] as String,
    displayName: json['displayName'] as String,
    avatar: MediaRef.fromJsonOrNull(json['avatar']),
    isLocalExpert: json['isLocalExpert'] as bool? ?? false,
  );
}
