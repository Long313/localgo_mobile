/// Reference to an image served by the API (avatar, place photo...).
/// `url` may be relative to the API origin; resolve it with `mediaUrlProvider`.
class MediaRef {
  const MediaRef({required this.id, required this.url});

  final String id;
  final String url;

  static MediaRef? fromJsonOrNull(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    return MediaRef(id: json['id'] as String, url: json['url'] as String);
  }
}
