import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/tag.dart';
import '../../../core/network/api_client.dart';
import 'place_models.dart';

class PlacesRepository {
  PlacesRepository(this._api);

  final ApiClient _api;

  Future<List<Category>> categories() => _api.get(
    '/categories',
    decode: (d) => (d! as List)
        .cast<Map<String, dynamic>>()
        .map(Category.fromJson)
        .toList(),
  );

  Future<List<Tag>> tags() => _api.get('/tags', decode: (d) => Tag.listFrom(d));

  /// Published places, newest first. `q` is accent-insensitive on the server.
  Future<Paged<PlaceSummary>> search({
    String? q,
    String? categoryId,
    String? city,
    List<String> tagIds = const [],
    String? cursor,
    int limit = 20,
  }) => _api.getPage(
    '/places',
    query: {
      if (q != null && q.isNotEmpty) 'q': q,
      'categoryId': ?categoryId,
      if (city != null && city.isNotEmpty) 'city': city,
      if (tagIds.isNotEmpty) 'tagIds': tagIds.join(','),
      'cursor': ?cursor,
      'limit': limit,
    },
    item: PlaceSummary.fromJson,
  );

  /// Published places within [radiusKm] of a point, nearest first.
  Future<List<NearbyPlace>> nearby({
    required double lat,
    required double lng,
    double radiusKm = 5,
    String? categoryId,
    List<String> tagIds = const [],
    int limit = 50,
  }) => _api.get(
    '/places/nearby',
    query: {
      'lat': lat,
      'lng': lng,
      'radiusKm': radiusKm,
      'categoryId': ?categoryId,
      if (tagIds.isNotEmpty) 'tagIds': tagIds.join(','),
      'limit': limit,
    },
    decode: (d) => (d! as List)
        .cast<Map<String, dynamic>>()
        .map(NearbyPlace.fromJson)
        .toList(),
  );

  /// Published places in the visible map area (markers).
  Future<List<PlaceSummary>> inBounds({
    required double north,
    required double south,
    required double east,
    required double west,
    String? categoryId,
    List<String> tagIds = const [],
  }) => _api.get(
    '/places/in-bounds',
    query: {
      'north': north,
      'south': south,
      'east': east,
      'west': west,
      'categoryId': ?categoryId,
      if (tagIds.isNotEmpty) 'tagIds': tagIds.join(','),
    },
    decode: (d) => (d! as List)
        .cast<Map<String, dynamic>>()
        .map(PlaceSummary.fromJson)
        .toList(),
  );

  Future<List<City>> cities() => _api.get(
    '/places/cities',
    decode: (d) =>
        (d! as List).cast<Map<String, dynamic>>().map(City.fromJson).toList(),
  );

  Future<PlaceDetail> detail(String id) => _api.get(
    '/places/$id',
    decode: (d) => PlaceDetail.fromJson(d! as Map<String, dynamic>),
  );
}

final placesRepositoryProvider = Provider<PlacesRepository>(
  (ref) => PlacesRepository(ref.watch(apiClientProvider)),
);
