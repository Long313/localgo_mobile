import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/presentation/sign_in_prompt.dart';
import '../../places/presentation/widgets/place_card.dart';
import '../../reviews/presentation/widgets/review_card.dart';
import '../../trips/application/trips_providers.dart';
import '../application/saved_providers.dart';
import '../data/saved_repository.dart';
import 'collection_form.dart';

/// Saved tab: places, reviews, collections, trips.
class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(currentUserProvider) == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.navSaved)),
        body: SignInPrompt(
          icon: Icons.bookmark_border,
          title: l10n.saveAndPlan,
          message: l10n.savedSignInPrompt,
        ),
      );
    }
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.navSaved),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: l10n.places),
              const Tab(text: 'Review'),
              Tab(text: l10n.collections),
              Tab(text: l10n.trips),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_SavedPlaces(), _SavedReviews(), _Collections(), _Trips()],
        ),
      ),
    );
  }
}

class _SavedPlaces extends ConsumerWidget {
  const _SavedPlaces();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctl = ref.read(savedPlacesProvider.notifier);
    return PagedListView(
      state: ref.watch(savedPlacesProvider),
      onRefresh: ctl.refresh,
      onLoadMore: ctl.loadMore,
      skeleton: const PlaceCardSkeleton(),
      empty: EmptyStateView(
        icon: Icons.bookmark_border,
        title: l10n.noSavedPlaces,
        message: l10n.savePlaceHint,
      ),
      itemBuilder: (context, p) => PlaceCard(
        place: p,
        onTap: () => context.push(AppRoutes.placeDetail(p.id)),
      ),
    );
  }
}

class _SavedReviews extends ConsumerWidget {
  const _SavedReviews();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctl = ref.read(savedReviewsProvider.notifier);
    return PagedListView(
      state: ref.watch(savedReviewsProvider),
      onRefresh: ctl.refresh,
      onLoadMore: ctl.loadMore,
      skeleton: const ReviewCardSkeleton(),
      empty: EmptyStateView(
        icon: Icons.rate_review_outlined,
        title: l10n.noSavedReviews,
      ),
      itemBuilder: (context, r) => ReviewCard(review: r),
    );
  }
}

class _Collections extends ConsumerWidget {
  const _Collections();

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final r = await showCollectionForm(context);
    if (r == null) return;
    try {
      final c = await ref
          .read(savedRepositoryProvider)
          .createCollection(
            name: r.name,
            description: r.description,
            isPublic: r.isPublic,
          );
      ref.invalidate(myCollectionsProvider);
      await router.push(AppRoutes.collectionDetail(c.collection.id));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(myCollectionsProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'newCollection',
        onPressed: () => _create(context, ref),
        icon: const Icon(Icons.create_new_folder_outlined),
        label: Text(l10n.newCollection),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(myCollectionsProvider.future),
        child: list.when(
          loading: () => const CenteredTravelLoader(),
          error: (e, _) => ErrorStateView(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(myCollectionsProvider),
          ),
          data: (items) => items.isEmpty
              ? ListView(
                  children: [
                    const SizedBox(height: AppSpacing.xxxl),
                    EmptyStateView(
                      icon: Icons.collections_bookmark_outlined,
                      title: l10n.noCollections,
                      message: l10n.collectionsHint,
                    ),
                  ],
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.md,
                    AppSpacing.screenPadding,
                    96,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.md),
                  itemBuilder: (context, i) {
                    final c = items[i];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(AppSpacing.sm),
                        leading: ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(AppRadius.sm),
                          ),
                          child: SizedBox.square(
                            dimension: 56,
                            child: AppNetworkImage(
                              url: c.coverImage?.url,
                              cacheWidth: 200,
                            ),
                          ),
                        ),
                        title: Text(c.name),
                        subtitle: Text(
                          c.isPublic
                              ? l10n.placeCountPublic(c.placeCount)
                              : l10n.placeCountPrivate(c.placeCount),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push(AppRoutes.collectionDetail(c.id)),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

/// Entry to automatic itinerary suggestions.
class _SuggestCard extends StatelessWidget {
  const _SuggestCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.primaryContainer,
      child: ListTile(
        leading: Icon(Icons.auto_awesome, color: scheme.onPrimaryContainer),
        title: Text(l10n.tripSuggestion),
        subtitle: Text(l10n.tripSuggestionSubtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppRoutes.suggestTrip),
      ),
    );
  }
}

class _Trips extends ConsumerWidget {
  const _Trips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(myTripsProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'newTrip',
        onPressed: () => context.push(AppRoutes.newTrip),
        icon: const Icon(Icons.add),
        label: Text(l10n.createTrip),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(myTripsProvider.future),
        child: trips.when(
          loading: () => const CenteredTravelLoader(),
          error: (e, _) => ErrorStateView(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(myTripsProvider),
          ),
          data: (items) => items.isEmpty
              ? ListView(
                  padding: const EdgeInsets.all(AppSpacing.screenPadding),
                  children: [
                    const _SuggestCard(),
                    const SizedBox(height: AppSpacing.xxl),
                    EmptyStateView(
                      icon: Icons.luggage_outlined,
                      title: l10n.noTrips,
                      message: l10n.noTripsHint,
                    ),
                  ],
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.md,
                    AppSpacing.screenPadding,
                    96,
                  ),
                  itemCount: items.length + 1,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.md),
                  itemBuilder: (context, index) {
                    if (index == 0) return const _SuggestCard();
                    final t = items[index - 1];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(AppSpacing.sm),
                        leading: ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(AppRadius.sm),
                          ),
                          child: SizedBox.square(
                            dimension: 56,
                            child: AppNetworkImage(
                              url: t.coverImage?.url,
                              cacheWidth: 200,
                            ),
                          ),
                        ),
                        title: Text(t.title),
                        subtitle: Text(
                          [
                            if (t.destination != null) t.destination!,
                            '${formatIsoDate(t.startDate)} – ${formatIsoDate(t.endDate)}',
                            l10n.placeCount(t.stopCount),
                          ].join(' · '),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push(AppRoutes.tripDetail(t.id)),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
