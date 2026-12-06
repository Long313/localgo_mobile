import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/format.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../../../l10n/l10n.dart';
import '../../data/review_models.dart';
import 'author_row.dart';
import 'owner_reply_box.dart';
import 'tag_chips.dart';

/// Review in a list (feed, place reviews, profile). Tap opens the detail.
class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.review, this.showPlace = true});

  final Review review;

  /// Hide the place line when the list is already about one place.
  final bool showPlace;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.reviewDetail(review.id)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthorRow(
                author: review.author,
                subtitle: timeAgo(review.createdAt),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (showPlace)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Row(
                    children: [
                      Icon(
                        Icons.place_outlined,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          '${review.place.name} · ${review.place.city}',
                          style: theme.textTheme.titleSmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  StarRating(value: review.rating.toDouble()),
                  if (review.status == 'hidden') ...[
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      l10n.hiddenBadge,
                      style: muted?.copyWith(color: theme.colorScheme.error),
                    ),
                  ],
                ],
              ),
              if (review.title != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(review.title!, style: theme.textTheme.titleMedium),
              ],
              const SizedBox(height: AppSpacing.xs),
              Text(
                review.content,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
              if (review.images.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(AppRadius.md),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AppNetworkImage(
                          url: review.images.first.url,
                          cacheWidth: 800,
                          semanticLabel: l10n.reviewPhoto,
                        ),
                        if (review.images.length > 1)
                          Positioned(
                            right: AppSpacing.sm,
                            bottom: AppSpacing.sm,
                            child: _CountBadge('+${review.images.length - 1}'),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
              if (review.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                TagChips(tags: review.tags),
              ],
              if (review.ownerReply case final reply?) ...[
                const SizedBox(height: AppSpacing.sm),
                OwnerReplyBox(reply: reply, maxLines: 3),
              ],
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    review.likedByMe ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                    color: review.likedByMe
                        ? AppColors.secondary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text('${review.likeCount}', style: muted),
                  const SizedBox(width: AppSpacing.lg),
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 18,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text('${review.commentCount}', style: muted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: Colors.black54,
      borderRadius: AppRadius.chip,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    ),
  );
}

class ReviewCardSkeleton extends StatelessWidget {
  const ReviewCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) => const Card(
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SkeletonBox(width: 36, height: 36, borderRadius: AppRadius.chip),
              SizedBox(width: AppSpacing.sm),
              SkeletonBox(width: 140, height: 14),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          SkeletonBox(width: 100, height: 14),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(height: 12),
          SizedBox(height: AppSpacing.xs),
          SkeletonBox(height: 12),
        ],
      ),
    ),
  );
}
