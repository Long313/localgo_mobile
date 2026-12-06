import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../map/application/map_providers.dart';
import '../../places/application/places_providers.dart';
import '../../places/presentation/widgets/place_card.dart';
import '../application/trips_providers.dart';
import '../data/trip_models.dart';

/// "Gợi ý lịch trình": pick a city, number of days and interests; the backend
/// plans each day (morning → evening) and the plan can be saved as a trip.
class TripSuggestScreen extends ConsumerStatefulWidget {
  const TripSuggestScreen({super.key});

  static const maxDays = 14;

  @override
  ConsumerState<TripSuggestScreen> createState() => _TripSuggestScreenState();
}

class _TripSuggestScreenState extends ConsumerState<TripSuggestScreen> {
  String? _city;
  int _days = 3;
  final _tags = <String>{};
  DateTime _start = DateUtils.dateOnly(
    DateTime.now().add(const Duration(days: 1)),
  );
  SuggestionQuery? _query;
  bool _saving = false;

  void _suggest() {
    final city = _city;
    if (city == null) return;
    setState(() {
      _query = (
        city: city,
        days: _days,
        tagIds: (_tags.toList()..sort()).join(','),
      );
    });
  }

  Future<void> _save(TripSuggestion s) async {
    final router = GoRouter.of(context);
    // Wait for the session if it is still being restored.
    final me = await ref.read(authControllerProvider.future);
    if (me == null) {
      await router.push(AppRoutes.login);
      return;
    }
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final days = s.requestedDays;
      final trip = await createTripFromSuggestion(
        ref,
        TripDraft(
          title: l10n.tripTitleCityDays(s.city, days),
          destination: s.city,
          startDate: toIsoDate(_start),
          endDate: toIsoDate(_start.add(Duration(days: days - 1))),
          stops: [
            for (final d in s.days)
              for (final stop in d.stops) (stop.place.id, d.dayIndex),
          ],
        ),
      );
      unawaited(router.pushReplacement(AppRoutes.tripDetail(trip.trip.id)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cities = ref.watch(citiesProvider);
    final tags = ref.watch(tagsProvider).value ?? const [];
    final query = _query;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tripSuggestion)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          cities.when(
            data: (list) => DropdownButtonFormField<String>(
              initialValue: _city,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.city),
              items: [
                for (final c in list)
                  DropdownMenuItem(
                    value: c.name,
                    child: Text(
                      l10n.cityWithPlaceCount(c.name, c.placeCount),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (v) => setState(() => _city = v),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => ErrorStateView(
              message: friendlyError(e),
              onRetry: () => ref.invalidate(citiesProvider),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.numberOfDays,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              IconButton.outlined(
                tooltip: l10n.oneDayLess,
                icon: const Icon(Icons.remove),
                onPressed: _days > 1 ? () => setState(() => _days--) : null,
              ),
              SizedBox(
                width: 48,
                child: Text(
                  '$_days',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              IconButton.outlined(
                tooltip: l10n.oneDayMore,
                icon: const Icon(Icons.add),
                onPressed: _days < TripSuggestScreen.maxDays
                    ? () => setState(() => _days++)
                    : null,
              ),
            ],
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: Text(l10n.departureDate),
            subtitle: Text(formatDate(_start)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final today = DateUtils.dateOnly(DateTime.now());
              final picked = await showDatePicker(
                context: context,
                initialDate: _start,
                firstDate: today,
                lastDate: today.add(const Duration(days: 730)),
              );
              if (picked != null) setState(() => _start = picked);
            },
          ),
          if (tags.isNotEmpty) ...[
            Text(l10n.interestsMax5, style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final t in tags)
                  FilterChip(
                    label: Text(t.name),
                    selected: _tags.contains(t.id),
                    onSelected: (on) => setState(() {
                      if (!on) {
                        _tags.remove(t.id);
                      } else if (_tags.length < 5) {
                        _tags.add(t.id);
                      }
                    }),
                  ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            icon: const Icon(Icons.auto_awesome),
            label: Text(l10n.tripSuggestion),
            onPressed: _city == null ? null : _suggest,
          ),
          const SizedBox(height: AppSpacing.xl),
          if (query != null)
            ref
                .watch(tripSuggestionProvider(query))
                .when(
                  data: (s) => _Result(
                    suggestion: s,
                    saving: _saving,
                    onSave: () => _save(s),
                  ),
                  loading: () => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: TravelLoader(message: l10n.planningItinerary),
                    ),
                  ),
                  error: (e, _) => ErrorStateView(
                    message: friendlyError(e),
                    onRetry: () =>
                        ref.invalidate(tripSuggestionProvider(query)),
                  ),
                ),
        ],
      ),
    );
  }
}

Map<String, String> get _slotLabels => {
  'morning': l10n.morning,
  'lunch': l10n.lunch,
  'afternoon': l10n.afternoon,
  'evening': l10n.evening,
};

class _Result extends StatelessWidget {
  const _Result({
    required this.suggestion,
    required this.saving,
    required this.onSave,
  });

  final TripSuggestion suggestion;
  final bool saving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = suggestion;
    if (s.days.isEmpty) {
      return EmptyStateView(
        icon: Icons.travel_explore,
        title: l10n.notEnoughPlaces,
        message: l10n.notEnoughPlacesHint,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (s.days.length < s.requestedDays)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              l10n.partialItinerary(s.city, s.days.length),
              style: theme.textTheme.bodySmall,
            ),
          ),
        for (final d in s.days) ...[
          Text(l10n.dayN(d.dayIndex), style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          for (final stop in d.stops) ...[
            Text(
              _slotLabels[stop.slot] ?? stop.slot,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            PlaceCard(
              place: stop.place,
              onTap: () => context.push(AppRoutes.placeDetail(stop.place.id)),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
        FilledButton.icon(
          icon: const Icon(Icons.luggage_outlined),
          label: Text(l10n.saveAsTrip),
          onPressed: saving ? null : onSave,
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}
