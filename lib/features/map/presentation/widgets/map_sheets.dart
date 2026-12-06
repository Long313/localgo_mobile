import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/error_messages.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/brand.dart';
import '../../../../l10n/l10n.dart';
import '../../../places/application/places_providers.dart';
import '../../../places/data/place_models.dart';
import '../../application/map_providers.dart';

/// Pick a city (with published places) to move the map there.
Future<City?> showCityPicker(BuildContext context) =>
    showModalBottomSheet<City>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) =>
          const FractionallySizedBox(heightFactor: 0.75, child: _CityPicker()),
    );

class _CityPicker extends ConsumerStatefulWidget {
  const _CityPicker();

  @override
  ConsumerState<_CityPicker> createState() => _CityPickerState();
}

class _CityPickerState extends ConsumerState<_CityPicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(citiesProvider);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: TextField(
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.searchCityHint,
                prefixIcon: const Icon(Icons.location_city_outlined),
              ),
              onChanged: (v) => setState(() => _q = foldAccents(v)),
            ),
          ),
          Expanded(
            child: cities.when(
              data: (all) {
                final list = all.where((c) => c.key.contains(_q)).toList();
                if (list.isEmpty) {
                  return Center(child: Text(l10n.noPlacesHereYet));
                }
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final c = list[i];
                    return ListTile(
                      leading: const Icon(Icons.place_outlined),
                      title: Text(c.name),
                      trailing: Text(l10n.placeCount(c.placeCount)),
                      onTap: () => Navigator.pop(context, c),
                    );
                  },
                );
              },
              loading: () => const CenteredTravelLoader(),
              error: (e, _) => Center(child: Text(friendlyError(e))),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tags (ALL must match) and list radius.
Future<MapFilter?> showMapFilterSheet(
  BuildContext context,
  MapFilter current,
) => showModalBottomSheet<MapFilter>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _FilterSheet(initial: current),
);

class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet({required this.initial});

  final MapFilter initial;

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  late final Set<String> _tags = {...widget.initial.tagIds};
  late double _radius = widget.initial.radiusKm;

  static const radii = [1.0, 3.0, 5.0, 10.0, 20.0];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tags = ref.watch(tagsProvider).value ?? const [];
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        0,
        AppSpacing.xl,
        AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.filters, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.nearbyRadius, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              for (final r in radii)
                ChoiceChip(
                  label: Text('${r.toStringAsFixed(0)} km'),
                  selected: _radius == r,
                  onSelected: (_) => setState(() => _radius = r),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.experienceAllRequired, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final t in tags)
                FilterChip(
                  label: Text(t.name),
                  selected: _tags.contains(t.id),
                  onSelected: (_) => setState(() {
                    if (!_tags.remove(t.id)) _tags.add(t.id);
                  }),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () => Navigator.pop(
                    context,
                    widget.initial.copyWith(tagIds: const [], radiusKm: 5),
                  ),
                  child: Text(l10n.reset),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    widget.initial.copyWith(
                      tagIds: _tags.toList(),
                      radiusKm: _radius,
                    ),
                  ),
                  child: Text(l10n.apply),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
