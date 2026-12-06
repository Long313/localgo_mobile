import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/location/location_service.dart';
import '../../../core/map/app_map.dart';
import '../../../core/map/geo.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../places/data/place_models.dart';
import '../../places/presentation/widgets/category_chips.dart';
import '../../places/presentation/widgets/category_icon.dart';
import '../../places/presentation/widgets/place_card.dart';
import '../application/map_providers.dart';
import 'widgets/map_sheets.dart';

/// Map tab: full-screen map with markers for the visible area, city search,
/// category/tag filters, "my location" (permission asked only on tap),
/// marker preview, and a list view sorted by distance.
class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _camera = AppMapController();
  bool _listMode = false;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    // Never prompts: only uses the location if permission was granted before.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(userLocationProvider.notifier).refreshIfPermitted();
      final me = ref.read(userLocationProvider);
      if (me != null && mounted) _camera.moveTo(me, zoom: 15);
    });
  }

  @override
  void dispose() {
    _camera.dispose();
    super.dispose();
  }

  Future<void> _locate() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _locating = true);
    try {
      final r = await ref.read(userLocationProvider.notifier).locate();
      switch (r.status) {
        case LocationStatus.granted:
          _camera.moveTo(r.position!, zoom: 15);
        case LocationStatus.denied:
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.locationNotGranted)),
          );
        case LocationStatus.deniedForever:
          messenger.showSnackBar(
            SnackBar(
              content: Text(l10n.locationDeniedForever),
              action: SnackBarAction(
                label: l10n.openSettings,
                onPressed: () =>
                    ref.read(locationServiceProvider).openSettings(),
              ),
            ),
          );
        case LocationStatus.serviceDisabled:
          messenger.showSnackBar(SnackBar(content: Text(l10n.turnOnGps)));
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.locationFailed)));
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  Future<void> _pickCity() async {
    final city = await showCityPicker(context);
    if (city == null) return;
    ref.read(selectedMapPlaceProvider.notifier).select(null);
    _camera.moveTo(GeoPoint(city.latitude, city.longitude), zoom: 13);
  }

  Future<void> _openFilters() async {
    final next = await showMapFilterSheet(context, ref.read(mapFilterProvider));
    if (next != null) ref.read(mapFilterProvider.notifier).set(next);
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(mapFilterProvider);
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _listMode ? const _NearbyList() : _MapLayer(camera: _camera),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.sm,
                    AppSpacing.screenPadding,
                    0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Material(
                          elevation: 2,
                          borderRadius: AppRadius.chip,
                          color: Theme.of(context).colorScheme.surface,
                          child: InkWell(
                            borderRadius: AppRadius.chip,
                            onTap: _pickCity,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.lg,
                                vertical: AppSpacing.md,
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.search),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Text(
                                      l10n.searchCityHint,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Material(
                        elevation: 2,
                        shape: const CircleBorder(),
                        color: Theme.of(context).colorScheme.surface,
                        child: IconButton(
                          tooltip: l10n.filters,
                          onPressed: _openFilters,
                          icon: Badge(
                            isLabelVisible:
                                filter.tagIds.isNotEmpty ||
                                filter.radiusKm != 5,
                            label: Text(
                              '${filter.tagIds.length + (filter.radiusKm != 5 ? 1 : 0)}',
                            ),
                            child: const Icon(Icons.tune),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                CategoryChips(
                  selectedId: filter.categoryId,
                  onSelected: (id) => ref
                      .read(mapFilterProvider.notifier)
                      .set(
                        id == null
                            ? filter.copyWith(clearCategory: true)
                            : filter.copyWith(categoryId: id),
                      ),
                ),
                if (!_listMode) const _MapStatus(),
              ],
            ),
          ),
          // Buttons and the marker preview share one bottom column so the
          // buttons always sit just above the preview (never over the filters).
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    right: AppSpacing.lg,
                    bottom: AppSpacing.sm,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      FloatingActionButton.small(
                        heroTag: 'locate',
                        tooltip: l10n.myLocation,
                        onPressed: _locating ? null : _locate,
                        child: _locating
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.my_location),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      FloatingActionButton.extended(
                        heroTag: 'mode',
                        onPressed: () => setState(() => _listMode = !_listMode),
                        icon: Icon(_listMode ? Icons.map_outlined : Icons.list),
                        label: Text(_listMode ? l10n.navMap : l10n.list),
                      ),
                    ],
                  ),
                ),
                if (!_listMode) const _Preview(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapLayer extends ConsumerWidget {
  const _MapLayer({required this.camera});

  final AppMapController camera;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(mapPlacesProvider).value ?? const <PlaceSummary>[];
    final bounds = ref.read(mapBoundsProvider);
    return ref.watch(appMapBuilderProvider)(
      AppMapConfig(
        initialCenter:
            bounds?.center ??
            ref.read(userLocationProvider) ??
            defaultMapCenter,
        initialZoom: 13,
        controller: camera,
        userLocation: ref.watch(userLocationProvider),
        selectedMarkerId: ref.watch(selectedMapPlaceProvider),
        markerIcon: categoryIcon,
        markers: [
          for (final p in places)
            AppMapMarker(
              id: p.id,
              point: GeoPoint(p.latitude, p.longitude),
              label: p.name,
              iconKey: p.category.icon,
            ),
        ],
        onBoundsChanged: (b) => ref.read(mapBoundsProvider.notifier).set(b),
        onMarkerTap: (id) =>
            ref.read(selectedMapPlaceProvider.notifier).select(id),
        onMapTap: () =>
            ref.read(selectedMapPlaceProvider.notifier).select(null),
      ),
    );
  }
}

/// Loading bar / "nothing here" hint under the filters.
class _MapStatus extends ConsumerWidget {
  const _MapStatus();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(mapPlacesProvider);
    if (places.isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
        child: LinearProgressIndicator(),
      );
    }
    final String? message = switch (places) {
      AsyncError(:final error) => friendlyError(error),
      AsyncData(:final value)
          when value.isEmpty && ref.watch(mapBoundsProvider) != null =>
        l10n.noPlacesInArea,
      _ => null,
    };
    if (message == null) return const SizedBox.shrink();
    return Chip(
      label: Text(message),
      avatar: const Icon(Icons.info_outline, size: 18),
      backgroundColor: Theme.of(context).colorScheme.surface,
    );
  }
}

/// Bottom card for the tapped marker.
class _Preview extends ConsumerWidget {
  const _Preview();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedMapPlaceProvider);
    final places = ref.watch(mapPlacesProvider).value ?? const <PlaceSummary>[];
    final place = places.where((p) => p.id == id).firstOrNull;
    if (place == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final me = ref.watch(userLocationProvider);
    final distance = me == null
        ? null
        : distanceMeters(me, GeoPoint(place.latitude, place.longitude));
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Card(
          elevation: 4,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.push(AppRoutes.placeDetail(place.id)),
            // Height follows the text (large font scales), image fills it.
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 104,
                    child: AppNetworkImage(
                      url: place.coverImage?.url,
                      cacheWidth: 300,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            place.name,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Icon(
                                categoryIcon(place.category.icon),
                                size: 14,
                                color: theme.colorScheme.primary,
                              ),
                              Text(
                                ' ${place.category.name}',
                                style: theme.textTheme.bodySmall,
                              ),
                              if (place.reviewCount > 0)
                                Text(
                                  '  ·  ★ ${place.ratingAvg.toStringAsFixed(1)} (${place.reviewCount})',
                                  style: theme.textTheme.bodySmall,
                                ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            [
                              if (distance != null) formatDistance(distance),
                              place.area,
                            ].join(' · '),
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: AppSpacing.sm),
                    child: Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// List view: nearest places to the user (if located) or to the map centre.
class _NearbyList extends ConsumerWidget {
  const _NearbyList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(nearbyListProvider);
    final located = ref.watch(userLocationProvider) != null;
    final filter = ref.watch(mapFilterProvider);
    final theme = Theme.of(context);
    final km = filter.radiusKm.toStringAsFixed(0);
    final header = located
        ? l10n.nearYouWithin(km)
        : l10n.nearMapCenterWithin(km);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 120),
        child: list.when(
          data: (items) => RefreshIndicator(
            onRefresh: () => ref.refresh(nearbyListProvider.future),
            child: items.isEmpty
                ? ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.screenPadding),
                        child: Text(header, style: theme.textTheme.titleMedium),
                      ),
                      EmptyStateView(
                        icon: Icons.near_me_outlined,
                        title: l10n.noPlacesNearby,
                        message: l10n.noPlacesNearbyHint,
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenPadding,
                      0,
                      AppSpacing.screenPadding,
                      96,
                    ),
                    itemCount: items.length + 1,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.lg),
                    itemBuilder: (context, i) {
                      if (i == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.sm),
                          child: Text(
                            header,
                            style: theme.textTheme.titleMedium,
                          ),
                        );
                      }
                      final n = items[i - 1];
                      return PlaceCard(
                        place: n.place,
                        distanceMeters: n.distanceMeters,
                        onTap: () =>
                            context.push(AppRoutes.placeDetail(n.place.id)),
                      );
                    },
                  ),
          ),
          loading: () => const CenteredTravelLoader(),
          error: (e, _) => ErrorStateView(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(nearbyListProvider),
          ),
        ),
      ),
    );
  }
}
