import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/ads/ads.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/places_providers.dart';
import 'widgets/category_chips.dart';
import 'widgets/place_list_view.dart';

/// Text search (accent-insensitive on the server) + category filter.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.initialCategoryId});

  final String? initialCategoryId;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _text = TextEditingController();
  Timer? _debounce;
  late PlaceQuery _query = PlaceQuery(categoryId: widget.initialCategoryId);

  @override
  void dispose() {
    _debounce?.cancel();
    _text.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      setState(() => _query = _query.copyWith(q: value.trim()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: AppSpacing.lg),
          child: TextField(
            controller: _text,
            autofocus: widget.initialCategoryId == null,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.searchHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
            onChanged: _onChanged,
          ),
        ),
      ),
      body: Column(
        children: [
          CategoryChips(
            selectedId: _query.categoryId,
            onSelected: (id) => setState(
              () => _query = id == null
                  ? _query.copyWith(clearCategory: true)
                  : _query.copyWith(categoryId: id),
            ),
          ),
          _TagFilter(
            selected: _query.tagIds,
            onChanged: (ids) =>
                setState(() => _query = _query.copyWith(tagIds: ids)),
          ),
          Expanded(
            child: _query.isEmpty
                ? EmptyStateView(
                    icon: Icons.travel_explore,
                    title: l10n.whereTo,
                    message: l10n.searchTips,
                  )
                : PlaceListView(
                    query: _query,
                    emptyTitle: l10n.noMatchingPlaces,
                    emptyMessage: l10n.noMatchingPlacesHint,
                    // One ad after the 3rd result, then every 10.
                    afterItem: (_, i) => adAfter(i, first: 2, every: 10)
                        ? const NativeAdSlot(placement: AdPlacement.search)
                        : null,
                  ),
          ),
        ],
      ),
    );
  }
}

/// Multi-select experience-tag filter (places must have ALL selected tags).
class _TagFilter extends ConsumerWidget {
  const _TagFilter({required this.selected, required this.onChanged});

  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagsProvider).value ?? const [];
    if (tags.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding,
        ),
        itemCount: tags.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
        itemBuilder: (context, i) {
          final t = tags[i];
          final on = selected.contains(t.id);
          return FilterChip(
            label: Text(t.name),
            selected: on,
            visualDensity: VisualDensity.compact,
            onSelected: (_) => onChanged(
              on
                  ? selected.where((id) => id != t.id).toList()
                  : [...selected, t.id],
            ),
          );
        },
      ),
    );
  }
}
