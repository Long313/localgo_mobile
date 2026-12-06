import 'package:flutter/material.dart';

import '../../../../core/models/tag.dart';
import '../../../../core/theme/app_tokens.dart';

/// Read-only tag chips. [showCounts] appends the review count (place tags).
class TagChips extends StatelessWidget {
  const TagChips({super.key, required this.tags, this.showCounts = false});

  final List<Tag> tags;
  final bool showCounts;

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final t in tags)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: AppRadius.chip,
            ),
            child: Text(
              showCounts && t.reviewCount > 0
                  ? '${t.name} · ${t.reviewCount}'
                  : t.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
      ],
    );
  }
}
