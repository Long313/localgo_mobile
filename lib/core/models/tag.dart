import '../../l10n/catalog_names.dart';

/// Experience tag (backend `TagDto`). Groups: companion, purpose, vibe.
class Tag {
  const Tag({
    required this.id,
    required this.slug,
    required this._name,
    required this.group,
    required this.icon,
    this.reviewCount = 0,
  });

  final String id;
  final String slug;
  final String _name;

  /// In the app language when known, else the server's name.
  String get name => tagName(slug) ?? _name;
  final String group;
  final String icon;

  /// For place tags: number of reviews using it (0 for plain tags).
  final int reviewCount;

  factory Tag.fromJson(Map<String, dynamic> json) => Tag(
    id: json['id'] as String,
    slug: json['slug'] as String,
    name: json['name'] as String,
    group: json['group'] as String,
    icon: json['icon'] as String,
    reviewCount: json['reviewCount'] as int? ?? 0,
  );

  static List<Tag> listFrom(Object? json) => (json as List? ?? const [])
      .cast<Map<String, dynamic>>()
      .map(Tag.fromJson)
      .toList();
}
