import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/avatar.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../reviews/application/reviews_providers.dart';
import '../../reviews/presentation/report_sheet.dart';
import '../../reviews/presentation/widgets/author_row.dart';
import '../../reviews/presentation/widgets/review_card.dart';
import '../application/social_providers.dart';
import '../data/social_models.dart';

/// Public profile: badge, stats, follow, reviews.
class UserProfileScreen extends ConsumerWidget {
  const UserProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(publicProfileProvider(userId));
    final reviews = ref.watch(userReviewsProvider(userId));
    final reviewsCtl = ref.read(userReviewsProvider(userId).notifier);
    final me = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(profile.value?.displayName ?? l10n.profile),
        actions: [
          if (me != null && me.id != userId)
            IconButton(
              tooltip: l10n.reportUser,
              icon: const Icon(Icons.flag_outlined),
              onPressed: () => showReportSheet(
                context,
                targetType: 'user',
                targetId: userId,
              ),
            ),
        ],
      ),
      body: profile.when(
        loading: () => const CenteredTravelLoader(),
        error: (e, _) => ErrorStateView(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(publicProfileProvider(userId)),
        ),
        data: (p) => PagedListView(
          state: reviews,
          onRefresh: () async {
            ref.invalidate(publicProfileProvider(userId));
            await reviewsCtl.refresh();
          },
          onLoadMore: reviewsCtl.loadMore,
          skeleton: const ReviewCardSkeleton(),
          empty: EmptyStateView(
            icon: Icons.rate_review_outlined,
            title: l10n.noReviewsAtAll,
          ),
          header: [
            SliverToBoxAdapter(
              child: _Header(profile: p, isMe: me?.id == userId),
            ),
          ],
          itemBuilder: (context, r) => ReviewCard(review: r),
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.profile, required this.isMe});

  final PublicProfile profile;
  final bool isMe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final me = ref.watch(currentUserProvider);
    final s = profile.stats;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.sm,
      ),
      child: Column(
        children: [
          Avatar(media: profile.avatar, name: profile.displayName, size: 88),
          const SizedBox(height: AppSpacing.md),
          Text(
            profile.displayName,
            style: theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          if (profile.isLocalExpert) ...[
            const SizedBox(height: AppSpacing.xs),
            LocalExpertBadge(city: profile.expertCity),
          ],
          if (profile.homeCity != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(profile.homeCity!, style: theme.textTheme.bodySmall),
          ],
          if (profile.bio != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(profile.bio!, textAlign: TextAlign.center),
          ],
          const SizedBox(height: AppSpacing.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Stat(value: s.reviewCount, label: 'Review'),
              _Stat(
                value: s.followerCount,
                label: l10n.followers,
                onTap: () => context.push(AppRoutes.followers(profile.id)),
              ),
              _Stat(
                value: s.followingCount,
                label: l10n.following,
                onTap: () => context.push(AppRoutes.following(profile.id)),
              ),
              _Stat(value: s.contributionScore, label: l10n.contributionPoints),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (!isMe)
            SizedBox(
              width: double.infinity,
              child: profile.followedByMe
                  ? OutlinedButton(
                      onPressed: () => _toggle(context, ref),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(44),
                      ),
                      child: Text(l10n.following),
                    )
                  : FilledButton(
                      onPressed: () => me == null
                          ? context.push(AppRoutes.login)
                          : _toggle(context, ref),
                      child: Text(l10n.follow),
                    ),
            ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Review', style: theme.textTheme.titleMedium),
          ),
        ],
      ),
    );
  }

  Future<void> _toggle(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(publicProfileProvider(profile.id).notifier).toggleFollow();
      ref.invalidate(feedProvider('following'));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.onTap});

  final int value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Expanded: four stats share the width equally and labels wrap.
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: Column(
            children: [
              Text('$value', style: theme.textTheme.titleLarge),
              Text(
                label,
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
