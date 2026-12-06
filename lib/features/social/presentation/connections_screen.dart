import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../reviews/presentation/widgets/author_row.dart';
import '../application/social_providers.dart';

/// Followers (`side = followers`) or following (`side = following`) of a user.
class ConnectionsScreen extends ConsumerWidget {
  const ConnectionsScreen({
    super.key,
    required this.userId,
    required this.side,
  });

  final String userId;
  final String side;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = (userId: userId, side: side);
    final ctl = ref.read(connectionsProvider(key).notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(side == 'followers' ? l10n.followers : l10n.following),
      ),
      body: PagedListView(
        state: ref.watch(connectionsProvider(key)),
        onRefresh: ctl.refresh,
        onLoadMore: ctl.loadMore,
        spacing: AppSpacing.md,
        skeleton: const SkeletonBox(height: 40),
        empty: EmptyStateView(
          icon: Icons.people_outline,
          title: side == 'followers'
              ? l10n.noFollowers
              : l10n.notFollowingAnyone,
        ),
        itemBuilder: (context, user) => AuthorRow(author: user),
      ),
    );
  }
}
