import 'package:flutter/material.dart';

import '../../../../core/map/geo.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../l10n/l10n.dart';
import '../../data/place_models.dart';
import 'category_icon.dart';

/// Image-first card for a place in a list.
class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
    required this.onTap,
    this.distanceMeters,
  });

  final PlaceSummary place;
  final VoidCallback onTap;

  /// Shown next to the area when known (map list view).
  final num? distanceMeters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: AppNetworkImage(
                url: place.coverImage?.url,
                semanticLabel: l10n.photoOfPlace(place.name),
                cacheWidth: 800,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Icon(
                        categoryIcon(place.category.icon),
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(place.category.name, style: muted),
                      if (place.reviewCount > 0) ...[
                        Text('  ·  ', style: muted),
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: AppColors.rating,
                        ),
                        Text(
                          ' ${place.ratingAvg.toStringAsFixed(1)} (${place.reviewCount})',
                          style: muted,
                        ),
                      ],
                      if (place.priceLevel != null) ...[
                        Text('  ·  ', style: muted),
                        Text(priceLabel(place.priceLevel!), style: muted),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    distanceMeters == null
                        ? place.area
                        : '${formatDistance(distanceMeters!.toDouble())} · ${place.area}',
                    style: muted,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String priceLabel(int level) => '₫' * level.clamp(1, 4);

class PlaceCardSkeleton extends StatelessWidget {
  const PlaceCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: SkeletonBox(borderRadius: BorderRadius.zero),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 180, height: 16),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(width: 120, height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
