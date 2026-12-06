import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../l10n/l10n.dart';
import '../../places/application/places_providers.dart';
import '../../places/data/place_models.dart';
import '../../places/presentation/widgets/category_icon.dart';

/// Search sheet that returns the chosen published place (or null).
Future<PlaceSummary?> showPlacePicker(BuildContext context) =>
    showModalBottomSheet<PlaceSummary>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) =>
          const FractionallySizedBox(heightFactor: 0.85, child: _PlacePicker()),
    );

class _PlacePicker extends ConsumerStatefulWidget {
  const _PlacePicker();

  @override
  ConsumerState<_PlacePicker> createState() => _PlacePickerState();
}

class _PlacePickerState extends ConsumerState<_PlacePicker> {
  Timer? _debounce;
  String _q = '';

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(placeListProvider(PlaceQuery(q: _q)));
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: TextField(
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.findVisitedPlace,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (v) {
                _debounce?.cancel();
                _debounce = Timer(
                  const Duration(milliseconds: 350),
                  () => setState(() => _q = v.trim()),
                );
              },
            ),
          ),
          Expanded(
            child: results.when(
              data: (page) => page.items.isEmpty
                  ? Center(child: Text(l10n.placeNotFound))
                  : ListView.builder(
                      itemCount: page.items.length,
                      itemBuilder: (context, i) {
                        final p = page.items[i];
                        return ListTile(
                          leading: Icon(categoryIcon(p.category.icon)),
                          title: Text(p.name),
                          subtitle: Text(p.area),
                          onTap: () => Navigator.pop(context, p),
                        );
                      },
                    ),
              loading: () => const CenteredTravelLoader(),
              error: (e, _) => Center(child: Text(friendlyError(e))),
            ),
          ),
        ],
      ),
    );
  }
}
