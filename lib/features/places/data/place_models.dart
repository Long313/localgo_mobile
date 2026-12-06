import '../../../core/models/media_ref.dart';
import '../../../core/models/tag.dart';
import '../../../l10n/catalog_names.dart';

/// Backend `CategoryDto` / `CategoryRefDto`.
class Category {
  const Category({
    required this.id,
    required this.slug,
    required this._name,
    required this.icon,
  });

  final String id;
  final String slug;
  final String _name;

  /// In the app language when known, else the server's name.
  String get name => categoryName(slug) ?? _name;

  /// Icon key mapped to a local icon (see `category_icon.dart`).
  final String icon;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String,
    slug: json['slug'] as String,
    name: json['name'] as String,
    icon: json['icon'] as String,
  );
}

/// Backend `PlaceSummaryDto`.
class PlaceSummary {
  const PlaceSummary({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.district,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.priceLevel,
    required this.coverImage,
    this.ratingAvg = 0,
    this.reviewCount = 0,
    this.topTags = const [],
  });

  final String id;
  final String name;
  final Category category;
  final String address;
  final String? district;
  final String city;
  final double latitude;
  final double longitude;

  /// 1 (cheap) … 4 (expensive), or null if unknown.
  final int? priceLevel;
  final MediaRef? coverImage;

  /// Average of published reviews (0 when none).
  final double ratingAvg;
  final int reviewCount;
  final List<Tag> topTags;

  String get area => [district, city].whereType<String>().join(', ');

  factory PlaceSummary.fromJson(Map<String, dynamic> json) => PlaceSummary(
    id: json['id'] as String,
    name: json['name'] as String,
    category: Category.fromJson(json['category'] as Map<String, dynamic>),
    address: json['address'] as String,
    district: json['district'] as String?,
    city: json['city'] as String,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    priceLevel: json['priceLevel'] as int?,
    coverImage: MediaRef.fromJsonOrNull(json['coverImage']),
    ratingAvg: (json['ratingAvg'] as num? ?? 0).toDouble(),
    reviewCount: json['reviewCount'] as int? ?? 0,
    topTags: Tag.listFrom(json['topTags']),
  );
}

/// One opening interval. `dayOfWeek`: 1 = Monday … 7 = Sunday.
class OpeningHours {
  const OpeningHours({
    required this.dayOfWeek,
    required this.opensAt,
    required this.closesAt,
  });

  final int dayOfWeek;
  final String opensAt;
  final String closesAt;

  factory OpeningHours.fromJson(Map<String, dynamic> json) => OpeningHours(
    dayOfWeek: json['dayOfWeek'] as int,
    opensAt: json['opensAt'] as String,
    closesAt: json['closesAt'] as String,
  );
}

/// Backend `PlaceDetailDto`.
class PlaceDetail {
  const PlaceDetail({
    required this.summary,
    required this.description,
    required this.phone,
    required this.website,
    required this.status,
    required this.images,
    required this.hours,
    this.tags = const [],
    this.savedByMe = false,
    this.isVerifiedBusiness = false,
    this.managedByMe = false,
  });

  final PlaceSummary summary;
  final String? description;
  final String? phone;
  final String? website;

  /// `published` for public places; `pending` etc. only for the submitter/admin.
  final String status;
  final List<MediaRef> images;
  final List<OpeningHours> hours;

  /// All tags, most used first.
  final List<Tag> tags;

  final bool savedByMe;

  /// A verified business manages this place (Phase 5).
  final bool isVerifiedBusiness;

  /// The viewer is a verified manager of this place.
  final bool managedByMe;

  PlaceDetail copyWith({bool? savedByMe}) => PlaceDetail(
    summary: summary,
    description: description,
    phone: phone,
    website: website,
    status: status,
    images: images,
    hours: hours,
    tags: tags,
    savedByMe: savedByMe ?? this.savedByMe,
    isVerifiedBusiness: isVerifiedBusiness,
    managedByMe: managedByMe,
  );

  factory PlaceDetail.fromJson(Map<String, dynamic> json) => PlaceDetail(
    summary: PlaceSummary.fromJson(json),
    description: json['description'] as String?,
    phone: json['phone'] as String?,
    website: json['website'] as String?,
    status: json['status'] as String,
    images: (json['images'] as List)
        .map((e) => MediaRef.fromJsonOrNull(e)!)
        .toList(),
    hours: (json['hours'] as List)
        .cast<Map<String, dynamic>>()
        .map(OpeningHours.fromJson)
        .toList(),
    tags: Tag.listFrom(json['tags']),
    savedByMe: json['savedByMe'] as bool? ?? false,
    isVerifiedBusiness: json['isVerifiedBusiness'] as bool? ?? false,
    managedByMe: json['managedByMe'] as bool? ?? false,
  );
}

/// Place with its distance from a query point (backend `NearbyPlaceDto`).
class NearbyPlace {
  const NearbyPlace({required this.place, required this.distanceMeters});

  final PlaceSummary place;
  final int distanceMeters;

  factory NearbyPlace.fromJson(Map<String, dynamic> json) => NearbyPlace(
    place: PlaceSummary.fromJson(json),
    distanceMeters: json['distanceMeters'] as int,
  );
}

/// City with published places and their centre (backend `CityDto`).
class City {
  const City({
    required this.name,
    required this.key,
    required this.placeCount,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final String key;
  final int placeCount;
  final double latitude;
  final double longitude;

  factory City.fromJson(Map<String, dynamic> json) => City(
    name: json['name'] as String,
    key: json['key'] as String,
    placeCount: json['placeCount'] as int,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );
}
