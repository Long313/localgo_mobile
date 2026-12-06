import '../../../core/models/media_ref.dart';

/// The signed-in user's account (backend `MeDto`).
class Me {
  const Me({
    required this.id,
    required this.email,
    required this.role,
    required this.emailVerified,
    required this.profile,
    this.hasPassword = true,
  });

  final String id;
  final String email;
  final String role;
  final bool emailVerified;
  final Profile profile;

  /// False for Google / Apple accounts that never set a password.
  final bool hasPassword;

  bool get isAdmin => role == 'admin';

  factory Me.fromJson(Map<String, dynamic> json) => Me(
    id: json['id'] as String,
    email: json['email'] as String,
    role: json['role'] as String,
    emailVerified: json['emailVerified'] as bool,
    hasPassword: json['hasPassword'] as bool? ?? true,
    profile: Profile.fromJson(json['profile'] as Map<String, dynamic>),
  );
}

class Profile {
  const Profile({
    required this.displayName,
    this.bio,
    this.homeCity,
    this.avatar,
  });

  final String displayName;
  final String? bio;
  final String? homeCity;
  final MediaRef? avatar;

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    displayName: json['displayName'] as String,
    bio: json['bio'] as String?,
    homeCity: json['homeCity'] as String?,
    avatar: MediaRef.fromJsonOrNull(json['avatar']),
  );
}
