import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/reviews_providers.dart';
import 'widgets/review_card.dart';

/// All published reviews of a place, newest first.
class PlaceReviewsScreen extends ConsumerWidget {
  const PlaceReviewsScreen({super.key, required this.placeId, this.placeName});

  final String placeId;
  final String? placeName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctl = ref.read(placeReviewsProvider(placeId).notifier);
    return Scaffold(
      appBar: AppBar(title: Text(placeName ?? 'Review')),
      body: PagedListView(
        state: ref.watch(placeReviewsProvider(placeId)),
        onRefresh: ctl.refresh,
        onLoadMore: ctl.loadMore,
        skeleton: const ReviewCardSkeleton(),
        empty: EmptyStateView(
          icon: Icons.rate_review_outlined,
          title: l10n.noReviewsAtAll,
          message: l10n.beFirstToShare,
        ),
        itemBuilder: (context, r) => ReviewCard(review: r, showPlace: false),
      ),
    );
  }
}
