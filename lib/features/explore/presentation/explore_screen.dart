import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/ads/ads.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/presentation/sign_in_prompt.dart';
import '../../business/application/business_providers.dart';
import '../../business/presentation/widgets/sponsored_places_strip.dart';
import '../../notifications/presentation/widgets/notification_bell.dart';
import '../../places/application/places_providers.dart';
import '../../places/presentation/widgets/category_chips.dart';
import '../../places/presentation/widgets/place_list_view.dart';
import '../../reviews/application/reviews_providers.dart';
import '../../reviews/presentation/widgets/review_card.dart';
import '../../social/application/social_providers.dart';
import '../../social/presentation/top_reviewers_strip.dart';

/// Explore tab: places, the community feed (ranked) and the following feed.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.navExplore),
          actions: const [NotificationBell()],
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.places),
              Tab(text: l10n.feed),
              Tab(text: l10n.following),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _PlacesTab(),
            _FeedTab(tab: 'explore'),
            _FollowingTab(),
          ],
        ),
      ),
    );
  }
}

class _PlacesTab extends ConsumerWidget {
  const _PlacesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PlaceListView(
      query: const PlaceQuery(),
      onRefresh: () => ref.invalidate(sponsoredPlacesProvider),
      emptyMessage: l10n.placesEmptyHint,
      header: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.md,
              AppSpacing.screenPadding,
              0,
            ),
            child: Semantics(
              button: true,
              label: l10n.searchPlaces,
              child: TextField(
                readOnly: true,
                onTap: () => context.push(AppRoutes.search),
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: CategoryChips(
            selectedId: null,
            onSelected: (id) => context.push(AppRoutes.searchCategory(id)),
          ),
        ),
        const SliverToBoxAdapter(child: SponsoredPlacesStrip()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.sm,
            AppSpacing.screenPadding,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              l10n.recentlyUpdated,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedTab extends ConsumerWidget {
  const _FeedTab({required this.tab});

  final String tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctl = ref.read(feedProvider(tab).notifier);
    final isExplore = tab == 'explore';
    return PagedListView(
      state: ref.watch(feedProvider(tab)),
      onRefresh: () async {
        if (isExplore) ref.invalidate(topReviewersProvider);
        await ctl.refresh();
      },
      onLoadMore: ctl.loadMore,
      skeleton: const ReviewCardSkeleton(),
      header: [
        if (isExplore) const SliverToBoxAdapter(child: TopReviewersStrip()),
      ],
      empty: EmptyStateView(
        icon: isExplore ? Icons.dynamic_feed_outlined : Icons.people_outline,
        title: isExplore ? l10n.noReviewsAtAll : l10n.feedEmpty,
        message: isExplore
            ? l10n.communityReviewsAppearHere
            : l10n.followReviewersHint,
      ),
      // Community feed only: an ad after the 4th review, then every 8.
      afterItem: isExplore
          ? (_, i) => adAfter(i, first: 3, every: 8)
                ? const NativeAdSlot(placement: AdPlacement.feed)
                : null
          : null,
      itemBuilder: (context, r) => ReviewCard(review: r),
    );
  }
}

class _FollowingTab extends ConsumerWidget {
  const _FollowingTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(currentUserProvider) == null) {
      return SignInPrompt(
        icon: Icons.people_outline,
        title: l10n.yourFeed,
        message: l10n.yourFeedSignIn,
      );
    }
    return const _FeedTab(tab: 'following');
  }
}
