import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../../places/application/places_providers.dart';
import '../../places/data/place_models.dart';
import '../../reviews/data/review_models.dart';
import '../data/collection_models.dart';
import '../data/saved_repository.dart';

class SavedPlacesController extends PagedNotifier<PlaceSummary> {
  @override
  Future<Paged<PlaceSummary>> fetch(String? cursor) =>
      ref.read(savedRepositoryProvider).savedPlaces(cursor: cursor);
}

final savedPlacesProvider =
    AsyncNotifierProvider.autoDispose<
      SavedPlacesController,
      PagedState<PlaceSummary>
    >(SavedPlacesController.new);

class SavedReviewsController extends PagedNotifier<Review> {
  @override
  Future<Paged<Review>> fetch(String? cursor) =>
      ref.read(savedRepositoryProvider).savedReviews(cursor: cursor);
}

final savedReviewsProvider =
    AsyncNotifierProvider.autoDispose<
      SavedReviewsController,
      PagedState<Review>
    >(SavedReviewsController.new);

final myCollectionsProvider = FutureProvider.autoDispose<List<Collection>>(
  (ref) => ref.watch(savedRepositoryProvider).myCollections(),
);

/// Saves / unsaves a place, then refreshes what shows the saved state.
Future<void> setPlaceSaved(WidgetRef ref, String placeId, bool saved) async {
  await ref.read(savedRepositoryProvider).setPlaceSaved(placeId, saved: saved);
  ref
    ..invalidate(placeDetailProvider(placeId))
    ..invalidate(savedPlacesProvider);
}

/// One collection + owner actions.
class CollectionController extends AsyncNotifier<CollectionDetail> {
  CollectionController(this.id);

  final String id;

  SavedRepository get _repo => ref.read(savedRepositoryProvider);

  @override
  Future<CollectionDetail> build() => _repo.collection(id);

  Future<void> edit({String? name, String? description, bool? isPublic}) async {
    state = AsyncData(
      await _repo.updateCollection(
        id,
        name: name,
        description: description,
        isPublic: isPublic,
      ),
    );
    ref.invalidate(myCollectionsProvider);
  }

  Future<void> removePlace(String placeId) async {
    await _repo.removeFromCollection(id, placeId);
    ref
      ..invalidateSelf()
      ..invalidate(myCollectionsProvider);
  }

  Future<void> delete() async {
    await _repo.deleteCollection(id);
    ref.invalidate(myCollectionsProvider);
  }
}

final collectionProvider = AsyncNotifierProvider.autoDispose
    .family<CollectionController, CollectionDetail, String>(
      CollectionController.new,
    );
