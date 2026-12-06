import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/location/location_service.dart';
import '../../../core/map/geo.dart';
import '../../places/data/place_models.dart';
import '../../places/data/places_repository.dart';

/// Filters applied to both map markers and the "near me" list.
@immutable
class MapFilter {
  const MapFilter({this.categoryId, this.tagIds = const [], this.radiusKm = 5});

  final String? categoryId;
  final List<String> tagIds;

  /// Radius of the list view (km).
  final double radiusKm;

  int get activeCount =>
      (categoryId == null ? 0 : 1) + tagIds.length + (radiusKm == 5 ? 0 : 1);

  MapFilter copyWith({
    String? categoryId,
    bool clearCategory = false,
    List<String>? tagIds,
    double? radiusKm,
  }) => MapFilter(
    categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
    tagIds: tagIds ?? this.tagIds,
    radiusKm: radiusKm ?? this.radiusKm,
  );

  @override
  bool operator ==(Object other) =>
      other is MapFilter &&
      other.categoryId == categoryId &&
      listEquals(other.tagIds, tagIds) &&
      other.radiusKm == radiusKm;

  @override
  int get hashCode => Object.hash(categoryId, Object.hashAll(tagIds), radiusKm);
}

class MapFilterController extends Notifier<MapFilter> {
  @override
  MapFilter build() => const MapFilter();

  void set(MapFilter filter) => state = filter;
}

final mapFilterProvider = NotifierProvider<MapFilterController, MapFilter>(
  MapFilterController.new,
);

/// Last settled visible area of the map.
class MapBoundsController extends Notifier<GeoBounds?> {
  @override
  GeoBounds? build() => null;

  void set(GeoBounds bounds) => state = bounds;
}

final mapBoundsProvider = NotifierProvider<MapBoundsController, GeoBounds?>(
  MapBoundsController.new,
);

class SelectedPlaceController extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedMapPlaceProvider =
    NotifierProvider<SelectedPlaceController, String?>(
      SelectedPlaceController.new,
    );

/// Markers for the current bounds + filters.
final mapPlacesProvider = FutureProvider.autoDispose<List<PlaceSummary>>((
  ref,
) async {
  final bounds = ref.watch(mapBoundsProvider);
  final filter = ref.watch(mapFilterProvider);
  if (bounds == null) return const [];
  return ref
      .watch(placesRepositoryProvider)
      .inBounds(
        north: bounds.north,
        south: bounds.south,
        east: bounds.east,
        west: bounds.west,
        categoryId: filter.categoryId,
        tagIds: filter.tagIds,
      );
});

/// Point the list is measured from: the user if located, else the map centre.
final listReferencePointProvider = Provider<GeoPoint?>(
  (ref) =>
      ref.watch(userLocationProvider) ?? ref.watch(mapBoundsProvider)?.center,
);

/// "Near me" list: nearest places within the filter radius.
final nearbyListProvider = FutureProvider.autoDispose<List<NearbyPlace>>((
  ref,
) async {
  final point = ref.watch(listReferencePointProvider);
  final filter = ref.watch(mapFilterProvider);
  if (point == null) return const [];
  return ref
      .watch(placesRepositoryProvider)
      .nearby(
        lat: point.lat,
        lng: point.lng,
        radiusKm: filter.radiusKm,
        categoryId: filter.categoryId,
        tagIds: filter.tagIds,
      );
});

final citiesProvider = FutureProvider<List<City>>(
  (ref) => ref.watch(placesRepositoryProvider).cities(),
);

/// Default camera when nothing better is known (Hà Nội).
const defaultMapCenter = GeoPoint(21.0285, 105.8542);
