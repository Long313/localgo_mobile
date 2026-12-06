import '../../../core/models/media_ref.dart';
import '../../../core/models/user_summary.dart';
import '../../places/data/place_models.dart';

/// Backend `CollectionDto`.
class Collection {
  const Collection({
    required this.id,
    required this.name,
    required this.description,
    required this.isPublic,
    required this.placeCount,
    required this.coverImage,
    required this.owner,
  });

  final String id;
  final String name;
  final String? description;
  final bool isPublic;
  final int placeCount;
  final MediaRef? coverImage;
  final UserSummary owner;

  factory Collection.fromJson(Map<String, dynamic> json) => Collection(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    isPublic: json['isPublic'] as bool,
    placeCount: json['placeCount'] as int,
    coverImage: MediaRef.fromJsonOrNull(json['coverImage']),
    owner: UserSummary.fromJson(json['owner'] as Map<String, dynamic>),
  );
}

class CollectionItem {
  const CollectionItem({required this.place, required this.note});

  final PlaceSummary place;
  final String? note;

  factory CollectionItem.fromJson(Map<String, dynamic> json) => CollectionItem(
    place: PlaceSummary.fromJson(json['place'] as Map<String, dynamic>),
    note: json['note'] as String?,
  );
}

class CollectionDetail {
  const CollectionDetail({required this.collection, required this.items});

  final Collection collection;
  final List<CollectionItem> items;

  factory CollectionDetail.fromJson(Map<String, dynamic> json) =>
      CollectionDetail(
        collection: Collection.fromJson(json),
        items: (json['places'] as List)
            .cast<Map<String, dynamic>>()
            .map(CollectionItem.fromJson)
            .toList(),
      );
}
