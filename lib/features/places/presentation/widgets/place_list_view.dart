import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/widgets/paged_list_view.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../l10n/l10n.dart';
import '../../application/places_providers.dart';
import 'place_card.dart';

/// Paginated list of places for a [PlaceQuery].
class PlaceListView extends ConsumerWidget {
  const PlaceListView({
    super.key,
    required this.query,
    this.header = const [],
    this.emptyTitle,
    this.emptyMessage,
    this.onRefresh,
    this.afterItem,
  });

  final PlaceQuery query;

  /// Extra work on pull-to-refresh (e.g. reload sections in [header]).
  final VoidCallback? onRefresh;
  final List<Widget> header;

  /// Defaults to "no places yet".
  final String? emptyTitle;
  final String? emptyMessage;

  /// See [PagedListView.afterItem].
  final Widget? Function(BuildContext context, int index)? afterItem;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = placeListProvider(query);
    final controller = ref.read(provider.notifier);
    return PagedListView(
      state: ref.watch(provider),
      onRefresh: () async {
        onRefresh?.call();
        await controller.refresh();
      },
      onLoadMore: controller.loadMore,
      header: header,
      afterItem: afterItem,
      skeleton: const PlaceCardSkeleton(),
      empty: EmptyStateView(
        icon: Icons.search_off,
        title: emptyTitle ?? l10n.noPlacesYet,
        message: emptyMessage,
      ),
      itemBuilder: (context, place) => PlaceCard(
        place: place,
        onTap: () => context.push(AppRoutes.placeDetail(place.id)),
      ),
    );
  }
}
