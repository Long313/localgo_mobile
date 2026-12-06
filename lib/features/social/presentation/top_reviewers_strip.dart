import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/avatar.dart';
import '../../../l10n/l10n.dart';
import '../application/social_providers.dart';

/// Horizontal "Reviewer nổi bật" list (hidden when empty or on error).
class TopReviewersStrip extends ConsumerWidget {
  const TopReviewersStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final top = ref.watch(topReviewersProvider).value ?? const [];
    if (top.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.md,
            AppSpacing.screenPadding,
            AppSpacing.sm,
          ),
          child: Text(l10n.topReviewers, style: theme.textTheme.titleMedium),
        ),
        SizedBox(
          height: 108,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
            ),
            scrollDirection: Axis.horizontal,
            itemCount: top.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, i) {
              final r = top[i];
              return InkWell(
                onTap: () => context.push(AppRoutes.userProfile(r.user.id)),
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadius.md),
                ),
                child: SizedBox(
                  width: 76,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Avatar(
                            media: r.user.avatar,
                            name: r.user.displayName,
                            size: 56,
                          ),
                          if (r.user.isLocalExpert)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Icon(
                                Icons.verified,
                                size: 18,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        r.user.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        l10n.points(r.contributionScore),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
