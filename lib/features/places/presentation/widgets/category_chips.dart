import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../application/places_providers.dart';
import 'category_icon.dart';

/// Horizontal single-select category filter. Tapping the selected chip clears it.
/// Hidden when categories fail to load (filtering is optional).
class CategoryChips extends ConsumerWidget {
  const CategoryChips({
    super.key,
    required this.selectedId,
    required this.onSelected,
  });

  final String? selectedId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    return SizedBox(
      height: 56,
      child: categories.when(
        data: (items) => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
            vertical: AppSpacing.sm,
          ),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
          itemBuilder: (context, i) {
            final c = items[i];
            final selected = c.id == selectedId;
            return FilterChip(
              selected: selected,
              avatar: Icon(categoryIcon(c.icon), size: 18),
              label: Text(c.name),
              showCheckmark: false,
              onSelected: (_) => onSelected(selected ? null : c.id),
            );
          },
        ),
        loading: () => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(AppSpacing.md),
          itemCount: 4,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
          itemBuilder: (_, _) => const SkeletonBox(
            width: 96,
            height: 32,
            borderRadius: AppRadius.chip,
          ),
        ),
        error: (_, _) => const SizedBox.shrink(),
      ),
    );
  }
}
