import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../../../l10n/l10n.dart';
import '../../application/business_providers.dart';
import '../../data/business_models.dart';
import 'sponsored_label.dart';

/// Horizontal "Được tài trợ" section for Explore. Kept apart from community
/// content and hidden entirely when there is nothing running (or on error —
/// sponsored content is never essential).
class SponsoredPlacesStrip extends ConsumerWidget {
  const SponsoredPlacesStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(sponsoredPlacesProvider).value ?? const [];
    if (items.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
            ),
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    l10n.featuredPicks,
                    style: theme.textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                const SponsoredLabel(),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 196,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (_, i) => _SponsoredCard(item: items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SponsoredCard extends StatelessWidget {
  const _SponsoredCard({required this.item});

  final SponsoredPlace item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = item.place;
    return SizedBox(
      width: 232,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: AppColors.sponsored),
        ),
        child: InkWell(
          onTap: () => context.push(AppRoutes.placeDetail(p.id)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 112,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppNetworkImage(
                      url: p.coverImage?.url,
                      cacheWidth: 600,
                      semanticLabel: l10n.photoOf(p.name),
                    ),
                    const Positioned(
                      left: AppSpacing.sm,
                      top: AppSpacing.sm,
                      child: SponsoredLabel(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      p.area,
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    if (p.reviewCount > 0)
                      Row(
                        children: [
                          StarRating(value: p.ratingAvg, size: 14),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            '${p.ratingAvg.toStringAsFixed(1)} (${p.reviewCount})',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      )
                    else
                      Text(l10n.noRatingsYet, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
