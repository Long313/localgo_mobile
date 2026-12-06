import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../places/data/place_models.dart';
import '../../reviews/data/review_models.dart';
import 'collection_models.dart';

/// Saved places/reviews and collections.
class SavedRepository {
  SavedRepository(this._api);

  final ApiClient _api;

  Future<void> setPlaceSaved(String placeId, {required bool saved}) => saved
      ? _api.putNoContent('/places/$placeId/save')
      : _api.delete('/places/$placeId/save');

  Future<void> setReviewSaved(String reviewId, {required bool saved}) => saved
      ? _api.putNoContent('/reviews/$reviewId/save')
      : _api.delete('/reviews/$reviewId/save');

  Future<Paged<PlaceSummary>> savedPlaces({String? cursor}) => _api.getPage(
    '/users/me/saved-places',
    query: {'cursor': ?cursor},
    item: PlaceSummary.fromJson,
  );

  Future<Paged<Review>> savedReviews({String? cursor}) => _api.getPage(
    '/users/me/saved-reviews',
    query: {'cursor': ?cursor},
    item: Review.fromJson,
  );

  Future<List<Collection>> myCollections() => _api.get(
    '/collections',
    decode: (d) => (d! as List)
        .cast<Map<String, dynamic>>()
        .map(Collection.fromJson)
        .toList(),
  );

  Future<List<String>> collectionsContaining(String placeId) => _api.get(
    '/places/$placeId/my-collections',
    decode: (d) => (d! as List).cast<String>(),
  );

  Future<CollectionDetail> collection(String id) => _api.get(
    '/collections/$id',
    decode: (d) => CollectionDetail.fromJson(d! as Map<String, dynamic>),
  );

  Future<CollectionDetail> createCollection({
    required String name,
    String? description,
    bool isPublic = false,
  }) => _api.post(
    '/collections',
    body: {'name': name, 'description': description, 'isPublic': isPublic},
    decode: (d) => CollectionDetail.fromJson(d! as Map<String, dynamic>),
  );

  Future<CollectionDetail> updateCollection(
    String id, {
    String? name,
    String? description,
    bool? isPublic,
  }) => _api.patch(
    '/collections/$id',
    body: {'name': ?name, 'description': ?description, 'isPublic': ?isPublic},
    decode: (d) => CollectionDetail.fromJson(d! as Map<String, dynamic>),
  );

  Future<void> deleteCollection(String id) => _api.delete('/collections/$id');

  Future<void> addToCollection(String id, String placeId, {String? note}) =>
      _api.putNoContent(
        '/collections/$id/places/$placeId',
        body: {'note': ?note},
      );

  Future<void> removeFromCollection(String id, String placeId) =>
      _api.delete('/collections/$id/places/$placeId');
}

final savedRepositoryProvider = Provider<SavedRepository>(
  (ref) => SavedRepository(ref.watch(apiClientProvider)),
);
