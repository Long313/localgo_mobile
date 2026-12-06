import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/map/app_map.dart';
import '../../../core/map/geo.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/share_service.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../map/application/map_providers.dart';
import '../../places/presentation/widgets/category_icon.dart';
import '../../reviews/presentation/place_picker_sheet.dart';
import '../application/trip_share.dart';
import '../application/trips_providers.dart';
import '../data/trip_models.dart';

/// Itinerary by day. Owner can add, reorder (drag), move between days, edit
/// notes, remove stops; anyone can view a public trip, see it on the map, share.
class TripDetailScreen extends ConsumerStatefulWidget {
  const TripDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends ConsumerState<TripDetailScreen> {
  bool _mapView = false;

  /// 0 = all days on the map.
  int _mapDay = 0;

  TripController get _ctl => ref.read(tripProvider(widget.tripId).notifier);

  Future<void> _run(Future<void> Function() action) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  Future<void> _addPlace(int? day) async {
    final place = await showPlacePicker(context);
    if (place != null) await _run(() => _ctl.addStop(place.id, day));
  }

  Future<void> _moveStop(TripDetail t, TripStop stop) async {
    final target = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final d in t.days)
              ListTile(
                title: Text(l10n.dayN(d.dayIndex)),
                subtitle: Text(formatIsoDate(d.date)),
                onTap: () => Navigator.pop(ctx, d.dayIndex),
              ),
            ListTile(
              title: Text(l10n.unscheduled),
              onTap: () => Navigator.pop(ctx, 0),
            ),
          ],
        ),
      ),
    );
    if (target != null) {
      await _run(() => _ctl.moveStop(stop.id, target == 0 ? null : target));
    }
  }

  Future<void> _editNote(TripStop stop) async {
    final controller = TextEditingController(text: stop.note);
    final note = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(stop.place.name),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 300,
          decoration: InputDecoration(hintText: l10n.stopNoteHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (note != null) await _run(() => _ctl.editNote(stop.id, note));
  }

  Future<void> _delete() async {
    final router = GoRouter.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteTripQ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _run(() async {
        await _ctl.delete();
        router.pop();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final trip = ref.watch(tripProvider(widget.tripId));
    final me = ref.watch(currentUserProvider);
    final t = trip.value;
    final isOwner = t != null && me?.id == t.trip.owner.id;
    return Scaffold(
      appBar: AppBar(
        title: Text(t?.trip.title ?? l10n.trips),
        actions: [
          if (t != null) ...[
            IconButton(
              tooltip: _mapView ? l10n.viewItinerary : l10n.viewOnMap,
              icon: Icon(
                _mapView ? Icons.view_list_outlined : Icons.map_outlined,
              ),
              onPressed: () => setState(() => _mapView = !_mapView),
            ),
            IconButton(
              tooltip: l10n.share,
              icon: const Icon(Icons.ios_share),
              onPressed: () => ref
                  .read(shareServiceProvider)
                  .shareText(buildTripShareText(t), subject: t.trip.title),
            ),
          ],
          if (isOwner)
            PopupMenuButton<String>(
              tooltip: l10n.tripOptions,
              onSelected: (a) => a == 'edit'
                  ? context.push(AppRoutes.editTrip(widget.tripId))
                  : _delete(),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l10n.editDetails)),
                PopupMenuItem(value: 'delete', child: Text(l10n.deleteTrip)),
              ],
            ),
        ],
      ),
      body: trip.when(
        loading: () => const CenteredTravelLoader(),
        error: (e, _) => ErrorStateView(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(tripProvider(widget.tripId)),
        ),
        data: (t) => _mapView ? _mapLayer(t) : _itinerary(t, isOwner),
      ),
    );
  }

  Widget _itinerary(TripDetail t, bool isOwner) {
    final theme = Theme.of(context);
    return RefreshIndicator(
      onRefresh: () => ref.refresh(tripProvider(widget.tripId).future),
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            sliver: SliverList.list(
              children: [
                Text(
                  [
                    if (t.trip.destination != null) t.trip.destination!,
                    '${formatIsoDate(t.trip.startDate)} – ${formatIsoDate(t.trip.endDate)}',
                    l10n.packageDays(t.trip.dayCount),
                    t.trip.isPublic ? l10n.public : l10n.private,
                  ].join(' · '),
                  style: theme.textTheme.bodyMedium,
                ),
                if (t.note != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(t.note!),
                ],
              ],
            ),
          ),
          for (final d in t.days)
            ..._daySection(
              title: l10n.dayN(d.dayIndex),
              subtitle: formatIsoDate(d.date),
              day: d.dayIndex,
              stops: d.stops,
              trip: t,
              isOwner: isOwner,
            ),
          if (t.unscheduled.isNotEmpty || isOwner)
            ..._daySection(
              title: l10n.unscheduled,
              subtitle: null,
              day: 0,
              stops: t.unscheduled,
              trip: t,
              isOwner: isOwner,
            ),
          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxxl)),
        ],
      ),
    );
  }

  List<Widget> _daySection({
    required String title,
    required String? subtitle,
    required int day,
    required List<TripStop> stops,
    required TripDetail trip,
    required bool isOwner,
  }) {
    final theme = Theme.of(context);
    Widget tile(int i, TripStop s) => ListTile(
      key: ValueKey(s.id),
      leading: CircleAvatar(
        radius: 14,
        backgroundColor: theme.colorScheme.primary,
        child: Text(
          '${i + 1}',
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
      title: Text(s.place.name),
      subtitle: Text(
        [s.place.area, if (s.note != null) '📝 ${s.note}'].join('\n'),
        maxLines: 3,
      ),
      onTap: () => context.push(AppRoutes.placeDetail(s.place.id)),
      trailing: isOwner
          ? PopupMenuButton<String>(
              tooltip: l10n.stopOptions,
              onSelected: (a) => switch (a) {
                'move' => _moveStop(trip, s),
                'note' => _editNote(s),
                _ => _run(() => _ctl.removeStop(s.id)),
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'move',
                  child: Text(l10n.moveToAnotherDay),
                ),
                PopupMenuItem(value: 'note', child: Text(l10n.note)),
                PopupMenuItem(
                  value: 'remove',
                  child: Text(l10n.removeFromTrip),
                ),
              ],
            )
          : null,
    );

    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          AppSpacing.md,
          AppSpacing.sm,
          0,
        ),
        sliver: SliverToBoxAdapter(
          child: Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: title,
                    style: theme.textTheme.titleMedium,
                    children: [
                      if (subtitle != null)
                        TextSpan(
                          text: '  $subtitle',
                          style: theme.textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ),
              if (isOwner)
                TextButton.icon(
                  onPressed: () => _addPlace(day == 0 ? null : day),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.add),
                ),
            ],
          ),
        ),
      ),
      if (stops.isEmpty)
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              day == 0 ? l10n.noUnscheduledPlaces : l10n.noPlacesForDay,
              style: theme.textTheme.bodySmall,
            ),
          ),
        )
      else if (isOwner && stops.length > 1)
        SliverReorderableList(
          itemCount: stops.length,
          onReorderItem: (o, n) => _run(() => _ctl.reorder(day, o, n)),
          itemBuilder: (context, i) => ReorderableDelayedDragStartListener(
            key: ValueKey(stops[i].id),
            index: i,
            child: Material(child: tile(i, stops[i])),
          ),
        )
      else
        SliverList.list(
          children: [for (final (i, s) in stops.indexed) tile(i, s)],
        ),
    ];
  }

  Widget _mapLayer(TripDetail t) {
    final stops = [
      for (final d in t.days)
        if (_mapDay == 0 || d.dayIndex == _mapDay)
          for (final (i, s) in d.stops.indexed)
            (label: 'N${d.dayIndex}·${i + 1} ${s.place.name}', stop: s),
    ];
    final points = [
      for (final s in stops)
        GeoPoint(s.stop.place.latitude, s.stop.place.longitude),
    ];
    final center = points.isEmpty
        ? defaultMapCenter
        : GeoPoint(
            points.map((p) => p.lat).reduce((a, b) => a + b) / points.length,
            points.map((p) => p.lng).reduce((a, b) => a + b) / points.length,
          );
    return Column(
      children: [
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
              vertical: AppSpacing.sm,
            ),
            children: [
              ChoiceChip(
                label: Text(l10n.all),
                selected: _mapDay == 0,
                onSelected: (_) => setState(() => _mapDay = 0),
              ),
              for (final d in t.days) ...[
                const SizedBox(width: AppSpacing.xs),
                ChoiceChip(
                  label: Text(l10n.dayN(d.dayIndex)),
                  selected: _mapDay == d.dayIndex,
                  onSelected: (_) => setState(() => _mapDay = d.dayIndex),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: points.isEmpty
              ? EmptyStateView(
                  icon: Icons.map_outlined,
                  title: l10n.noPlacesToShow,
                )
              : KeyedSubtree(
                  // New map (camera) per day filter.
                  key: ValueKey(_mapDay),
                  child: ref.watch(appMapBuilderProvider)(
                    AppMapConfig(
                      initialCenter: center,
                      initialZoom: 12,
                      markerIcon: categoryIcon,
                      markers: [
                        for (final s in stops)
                          AppMapMarker(
                            id: s.stop.id,
                            point: GeoPoint(
                              s.stop.place.latitude,
                              s.stop.place.longitude,
                            ),
                            label: s.label,
                            iconKey: s.stop.place.category.icon,
                          ),
                      ],
                      onMarkerTap: (id) {
                        final s = stops.firstWhere((x) => x.stop.id == id).stop;
                        context.push(AppRoutes.placeDetail(s.place.id));
                      },
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
