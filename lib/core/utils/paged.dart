import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_client.dart';

/// State of an infinite-scroll list backed by cursor pagination.
class PagedState<T> {
  const PagedState({
    required this.items,
    required this.nextCursor,
    this.loadingMore = false,
    this.loadMoreError,
  });

  final List<T> items;
  final String? nextCursor;
  final bool loadingMore;
  final Object? loadMoreError;

  bool get hasMore => nextCursor != null;

  PagedState<T> copyWith({
    List<T>? items,
    String? nextCursor,
    bool clearCursor = false,
    bool? loadingMore,
    Object? loadMoreError,
  }) => PagedState(
    items: items ?? this.items,
    nextCursor: clearCursor ? null : (nextCursor ?? this.nextCursor),
    loadingMore: loadingMore ?? this.loadingMore,
    loadMoreError: loadMoreError,
  );
}

/// Base controller for a paginated list: implement [fetch].
abstract class PagedNotifier<T> extends AsyncNotifier<PagedState<T>> {
  Future<Paged<T>> fetch(String? cursor);

  @override
  Future<PagedState<T>> build() async {
    final page = await fetch(null);
    return PagedState(items: page.items, nextCursor: page.nextCursor);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(build);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final page = await fetch(current.nextCursor);
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...page.items],
          nextCursor: page.nextCursor,
          clearCursor: page.nextCursor == null,
          loadingMore: false,
        ),
      );
    } catch (e) {
      state = AsyncData(current.copyWith(loadingMore: false, loadMoreError: e));
    }
  }

  /// Replaces one item in place (e.g. after liking a review).
  void updateWhere(bool Function(T) test, T Function(T) update) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        items: [for (final i in current.items) test(i) ? update(i) : i],
        nextCursor: current.nextCursor,
        clearCursor: current.nextCursor == null,
        loadMoreError: current.loadMoreError,
      ),
    );
  }

  void removeWhere(bool Function(T) test) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        items: current.items.where((i) => !test(i)).toList(),
        nextCursor: current.nextCursor,
        clearCursor: current.nextCursor == null,
      ),
    );
  }
}
