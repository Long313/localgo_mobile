import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/models/user_summary.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/avatar.dart';

/// Avatar + name (+ Local Expert badge) + subtitle. Tap opens the profile.
class AuthorRow extends StatelessWidget {
  const AuthorRow({
    super.key,
    required this.author,
    this.subtitle,
    this.trailing,
  });

  final UserSummary author;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => context.push(AppRoutes.userProfile(author.id)),
      borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
      child: Row(
        children: [
          Avatar(media: author.avatar, name: author.displayName, size: 36),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        author.displayName,
                        style: theme.textTheme.titleSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (author.isLocalExpert) ...[
                      const SizedBox(width: AppSpacing.xs),
                      const LocalExpertBadge(),
                    ],
                  ],
                ),
                if (subtitle != null)
                  Text(subtitle!, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class LocalExpertBadge extends StatelessWidget {
  const LocalExpertBadge({super.key, this.city});

  final String? city;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: AppRadius.chip,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, size: 14, color: scheme.primary),
          const SizedBox(width: AppSpacing.xxs),
          Text(
            city == null ? 'Local Expert' : 'Local Expert · $city',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
