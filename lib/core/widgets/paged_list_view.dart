import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../network/error_messages.dart';
import '../theme/app_tokens.dart';
import '../utils/paged.dart';
import 'brand.dart';
import 'state_views.dart';

/// Generic infinite-scroll list: skeleton, empty, error (+retry), pull to
/// refresh, prefetch before the end, "load more failed → retry" footer.
/// [header] slivers scroll with the list.
class PagedListView<T> extends StatelessWidget {
  const PagedListView({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onLoadMore,
    required this.itemBuilder,
    required this.skeleton,
    required this.empty,
    this.header = const [],
    this.afterItem,
    this.spacing = AppSpacing.lg,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.screenPadding,
      AppSpacing.sm,
      AppSpacing.screenPadding,
      AppSpacing.xl,
    ),
  });

  final AsyncValue<PagedState<T>> state;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final Widget skeleton;
  final Widget empty;
  final List<Widget> header;

  /// Optional widget placed after item `index` (e.g. an ad); null = none.
  final Widget? Function(BuildContext context, int index)? afterItem;
  final double spacing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final Widget body = switch (state) {
      AsyncData(:final value) when value.items.isEmpty => SliverFillRemaining(
        hasScrollBody: false,
        child: empty,
      ),
      AsyncData(:final value) => SliverList.separated(
        itemCount: value.items.length + 1,
        separatorBuilder: (context, i) {
          final extra = i < value.items.length
              ? afterItem?.call(context, i)
              : null;
          return extra == null
              ? SizedBox(height: spacing)
              : Padding(
                  padding: EdgeInsets.symmetric(vertical: spacing),
                  child: extra,
                );
        },
        itemBuilder: (context, i) {
          if (i == value.items.length) {
            return PagedFooter(state: value, onRetry: onLoadMore);
          }
          // Prefetch near the end; deferred (no provider writes during build)
          // and paused after a failure until the user taps retry.
          if (i >= value.items.length - 3 &&
              value.hasMore &&
              value.loadMoreError == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) => onLoadMore());
          }
          return itemBuilder(context, value.items[i]);
        },
      ),
      AsyncError(:final error) => SliverFillRemaining(
        hasScrollBody: false,
        child: ErrorStateView(
          message: friendlyError(error),
          onRetry: onRefresh,
        ),
      ),
      _ => SliverList.separated(
        itemCount: 3,
        separatorBuilder: (_, _) => SizedBox(height: spacing),
        itemBuilder: (_, _) => skeleton,
      ),
    };

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          ...header,
          SliverPadding(padding: padding, sliver: body),
        ],
      ),
    );
  }
}

class PagedFooter extends StatelessWidget {
  const PagedFooter({super.key, required this.state, required this.onRetry});

  final PagedState<Object?> state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.loadingMore) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: TravelLoader(size: 64)),
      );
    }
    if (state.loadMoreError != null) {
      return Center(
        child: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: Text(l10n.loadMoreFailed),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
