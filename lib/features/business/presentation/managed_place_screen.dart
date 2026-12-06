import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../places/application/places_providers.dart';
import '../application/business_providers.dart';
import '../data/business_models.dart';

/// Dashboard of one managed place: analytics + management actions.
class ManagedPlaceScreen extends ConsumerStatefulWidget {
  const ManagedPlaceScreen({super.key, required this.placeId});

  final String placeId;

  @override
  ConsumerState<ManagedPlaceScreen> createState() => _ManagedPlaceScreenState();
}

class _ManagedPlaceScreenState extends ConsumerState<ManagedPlaceScreen> {
  int _days = 30;

  @override
  Widget build(BuildContext context) {
    final key = (widget.placeId, _days);
    final analytics = ref.watch(placeAnalyticsProvider(key));
    final name = ref
        .watch(placeDetailProvider(widget.placeId))
        .value
        ?.summary
        .name;
    return Scaffold(
      appBar: AppBar(title: Text(name ?? l10n.managePlace)),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(placeAnalyticsProvider(key).future),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            SegmentedButton<int>(
              segments: [
                ButtonSegment(value: 7, label: Text(l10n.days7)),
                ButtonSegment(value: 30, label: Text(l10n.days30)),
                ButtonSegment(value: 90, label: Text(l10n.days90)),
              ],
              selected: {_days},
              onSelectionChanged: (s) => setState(() => _days = s.first),
            ),
            const SizedBox(height: AppSpacing.lg),
            ...analytics.when(
              data: (a) => [_Stats(a: a)],
              loading: () => const [
                SkeletonBox(height: 160),
                SizedBox(height: AppSpacing.lg),
                SkeletonBox(height: 140),
              ],
              error: (e, _) => [
                ErrorStateView(
                  message: friendlyError(e),
                  onRetry: () => ref.invalidate(placeAnalyticsProvider(key)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            _Actions(
              placeId: widget.placeId,
              unreplied: analytics.value?.unrepliedReviewCount,
            ),
          ],
        ),
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.a});

  final PlaceAnalytics a;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${formatIsoDate(a.from)} – ${formatIsoDate(a.to)}',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.visibility_outlined,
                label: l10n.views,
                value: '${a.views}',
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _StatTile(
                icon: Icons.bookmark_border,
                label: l10n.newSaves,
                value: '${a.saves}',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.rate_review_outlined,
                label: l10n.newReviews,
                value: '${a.reviews}',
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _StatTile(
                icon: Icons.star_outline,
                label: l10n.reviewsAndSaves(a.reviewCount, a.saveCount),
                value: a.reviewCount == 0
                    ? '–'
                    : a.ratingAvg.toStringAsFixed(1),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.viewsPerDay, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        _DailyBars(daily: a.daily),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.ratingDistribution, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        _RatingBars(distribution: a.ratingDistribution),
        const SizedBox(height: AppSpacing.md),
        Text(l10n.analyticsPrivacy, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: theme.colorScheme.primary),
              const SizedBox(height: AppSpacing.xs),
              Text(value, style: theme.textTheme.headlineSmall),
              Text(
                label,
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Minimal bar chart of daily views (no chart dependency).
class _DailyBars extends StatelessWidget {
  const _DailyBars({required this.daily});

  final List<DailyStat> daily;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final peak = daily.fold<int>(0, (m, d) => math.max(m, d.views));
    if (peak == 0) {
      return Text(l10n.noViewsInPeriod, style: theme.textTheme.bodySmall);
    }
    final gap = daily.length > 31 ? 1.0 : 2.0;
    return Semantics(
      label: l10n.viewsChartLabel(peak),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.peakPerDay(peak), style: theme.textTheme.bodySmall),
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            height: 96,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final d in daily)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: gap / 2),
                      child: FractionallySizedBox(
                        heightFactor: d.views == 0 ? 0.02 : d.views / peak,
                        alignment: Alignment.bottomCenter,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: d.views == 0
                                ? theme.colorScheme.outlineVariant
                                : theme.colorScheme.primary,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(AppSpacing.xxs),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Flexible(
                child: Text(
                  formatIsoDate(daily.first.date),
                  style: theme.textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  formatIsoDate(daily.last.date),
                  style: theme.textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RatingBars extends StatelessWidget {
  const _RatingBars({required this.distribution});

  final Map<int, int> distribution;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = distribution.values.fold<int>(0, (s, c) => s + c);
    return Column(
      children: [
        for (final star in [5, 4, 3, 2, 1])
          Semantics(
            label: '$star sao: ${distribution[star] ?? 0} review',
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
              child: Row(
                children: [
                  SizedBox(width: 28, child: Text('$star★')),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: AppRadius.chip,
                      child: LinearProgressIndicator(
                        minHeight: 8,
                        value: total == 0
                            ? 0
                            : (distribution[star] ?? 0) / total,
                        color: AppColors.rating,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                        semanticsLabel: '$star sao',
                        semanticsValue: '${distribution[star] ?? 0} review',
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 36,
                    child: Text(
                      '${distribution[star] ?? 0}',
                      textAlign: TextAlign.end,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.placeId, required this.unreplied});

  final String placeId;
  final int? unreplied;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.forum_outlined),
            title: Text(l10n.replyToReviews),
            subtitle: unreplied == null
                ? null
                : Text(
                    unreplied == 0
                        ? l10n.allAnswered
                        : l10n.unrepliedCount(unreplied!),
                  ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.businessReviews(placeId)),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: Text(l10n.editInfo),
            subtitle: Text(l10n.editInfoSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.editManagedPlace(placeId)),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.campaign_outlined),
            title: Text(l10n.promotion),
            subtitle: Text(l10n.promotionSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.businessPromotions(placeId)),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.open_in_new),
            title: Text(l10n.viewPublicPage),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.placeDetail(placeId)),
          ),
        ],
      ),
    );
  }
}
