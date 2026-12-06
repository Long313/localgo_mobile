import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/brand.dart';
import '../../../l10n/l10n.dart';
import '../application/trips_providers.dart';
import '../data/trip_models.dart';
import '../data/trips_repository.dart';

/// Pick one of my trips, then a day (or "unscheduled"), and add the place.
Future<void> showAddToTripSheet(BuildContext context, String placeId) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _Sheet(placeId: placeId),
    );

class _Sheet extends ConsumerStatefulWidget {
  const _Sheet({required this.placeId});

  final String placeId;

  @override
  ConsumerState<_Sheet> createState() => _SheetState();
}

class _SheetState extends ConsumerState<_Sheet> {
  Trip? _trip;

  Future<void> _add(int? day) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await ref
          .read(tripsRepositoryProvider)
          .addStop(_trip!.id, widget.placeId, dayIndex: day);
      ref
        ..invalidate(myTripsProvider)
        ..invalidate(tripProvider(_trip!.id));
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.addedToTrip(_trip!.title))),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final trips = ref.watch(myTripsProvider);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Text(
                _trip == null
                    ? l10n.addToTrip
                    : l10n.chooseDayFor(_trip!.title),
                style: theme.textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Flexible(
              child: _trip != null
                  ? ListView(
                      shrinkWrap: true,
                      children: [
                        for (var d = 1; d <= _trip!.dayCount; d++)
                          ListTile(
                            leading: CircleAvatar(child: Text('$d')),
                            title: Text(l10n.dayN(d)),
                            subtitle: Text(
                              formatDate(
                                DateTime.parse(_trip!.startDate)
                                    .add(Duration(days: d - 1)),
                              ),
                            ),
                            onTap: () => _add(d),
                          ),
                        ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.schedule),
                          ),
                          title: Text(l10n.unscheduled),
                          onTap: () => _add(null),
                        ),
                      ],
                    )
                  : trips.when(
                      data: (list) => ListView(
                        shrinkWrap: true,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.add),
                            title: Text(l10n.createNewTrip),
                            onTap: () {
                              Navigator.pop(context);
                              context.push(AppRoutes.newTrip);
                            },
                          ),
                          if (list.isEmpty)
                            Padding(
                              padding: const EdgeInsets.all(AppSpacing.xl),
                              child: Text(
                                l10n.noTripsYet,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          for (final t in list)
                            ListTile(
                              leading: const Icon(Icons.luggage_outlined),
                              title: Text(t.title),
                              subtitle: Text(
                                l10n.tripDatesAndCount(
                                  formatIsoDate(t.startDate),
                                  formatIsoDate(t.endDate),
                                  t.stopCount,
                                ),
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => setState(() => _trip = t),
                            ),
                        ],
                      ),
                      loading: () => const Padding(
                        padding: EdgeInsets.all(AppSpacing.xl),
                        child: Center(child: TravelLoader(size: 72)),
                      ),
                      error: (e, _) => Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Text(friendlyError(e)),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
