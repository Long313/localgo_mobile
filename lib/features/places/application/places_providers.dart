import 'package:flutter/foundation.dart' show immutable, listEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/tag.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../data/place_models.dart';
import '../data/places_repository.dart';

/// Active categories, cached for the app session.
final categoriesProvider = FutureProvider<List<Category>>(
  (ref) => ref.watch(placesRepositoryProvider).categories(),
);

/// Active experience tags (all groups), cached for the app session.
final tagsProvider = FutureProvider<List<Tag>>(
  (ref) => ref.watch(placesRepositoryProvider).tags(),
);

final placeDetailProvider = FutureProvider.autoDispose
    .family<PlaceDetail, String>(
      (ref, id) => ref.watch(placesRepositoryProvider).detail(id),
    );

/// Filter for a place list. Value-equal so it can key a provider family.
@immutable
class PlaceQuery {
  const PlaceQuery({this.q = '', this.categoryId, this.tagIds = const []});

  final String q;
  final String? categoryId;
  final List<String> tagIds;

  bool get isEmpty => q.trim().isEmpty && categoryId == null && tagIds.isEmpty;

  PlaceQuery copyWith({
    String? q,
    String? categoryId,
    bool clearCategory = false,
    List<String>? tagIds,
  }) => PlaceQuery(
    q: q ?? this.q,
    categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
    tagIds: tagIds ?? this.tagIds,
  );

  @override
  bool operator ==(Object other) =>
      other is PlaceQuery &&
      other.q == q &&
      other.categoryId == categoryId &&
      listEquals(other.tagIds, tagIds);

  @override
  int get hashCode => Object.hash(q, categoryId, Object.hashAll(tagIds));
}

/// Infinite-scroll list of published places for one [PlaceQuery].
class PlaceListController extends PagedNotifier<PlaceSummary> {
  PlaceListController(this.query);

  final PlaceQuery query;
  static const pageSize = 20;

  @override
  Future<Paged<PlaceSummary>> fetch(String? cursor) => ref
      .read(placesRepositoryProvider)
      .search(
        q: query.q.trim(),
        categoryId: query.categoryId,
        tagIds: query.tagIds,
        cursor: cursor,
        limit: pageSize,
      );
}

final placeListProvider = AsyncNotifierProvider.autoDispose
    .family<PlaceListController, PagedState<PlaceSummary>, PlaceQuery>(
      PlaceListController.new,
    );
