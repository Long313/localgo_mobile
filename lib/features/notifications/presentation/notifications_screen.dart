import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/avatar.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/notifications_providers.dart';
import '../application/push_messaging.dart';
import '../data/notification_models.dart';

/// Inbox: likes, comments, replies, followers and business decisions.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctl = ref.read(notificationsProvider.notifier);
    final hasUnread = (ref.watch(unreadCountProvider).value ?? 0) > 0;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notifications),
        actions: [
          if (hasUnread)
            IconButton(
              tooltip: l10n.markAllRead,
              icon: const Icon(Icons.done_all),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                try {
                  await markAllNotificationsRead(ref);
                } catch (e) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(friendlyError(e))),
                  );
                }
              },
            ),
        ],
      ),
      body: PagedListView(
        state: ref.watch(notificationsProvider),
        onRefresh: () async {
          ref.invalidate(unreadCountProvider);
          await ctl.refresh();
        },
        onLoadMore: ctl.loadMore,
        spacing: AppSpacing.xs,
        header: const [SliverToBoxAdapter(child: _EnablePushBanner())],
        skeleton: const SkeletonBox(height: 64),
        empty: EmptyStateView(
          icon: Icons.notifications_none,
          title: l10n.noNotifications,
          message: l10n.noNotificationsHint,
        ),
        itemBuilder: (context, n) => NotificationTile(
          notification: n,
          onTap: () async {
            final route = n.route;
            unawaited(markNotificationRead(ref, n).catchError((Object _) {}));
            if (route != null) await context.push(route);
          },
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  static IconData iconFor(String type) => switch (type) {
    'review_liked' => Icons.favorite,
    'review_commented' => Icons.chat_bubble,
    'review_replied' => Icons.storefront,
    'new_follower' => Icons.person_add,
    'claim_approved' || 'claim_rejected' => Icons.verified_outlined,
    _ => Icons.campaign,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final n = notification;
    final actor = n.actor;
    return Semantics(
      button: true,
      label: n.read ? null : l10n.unread,
      child: Material(
        color: n.read
            ? Colors.transparent
            : scheme.primaryContainer.withValues(alpha: 0.35),
        borderRadius: AppRadius.card,
        child: InkWell(
          borderRadius: AppRadius.card,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (actor != null)
                  Avatar(media: actor.avatar, name: actor.displayName)
                else
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: scheme.secondaryContainer,
                    child: Icon(
                      iconFor(n.type),
                      size: 20,
                      color: scheme.onSecondaryContainer,
                    ),
                  ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: n.read
                              ? FontWeight.w500
                              : FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(n.body, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        timeAgo(n.createdAt),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (!n.read)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Icon(Icons.circle, size: 10, color: scheme.primary),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Offers push only when this build supports it and it isn't allowed yet;
/// the system prompt appears only after the user taps the button.
class _EnablePushBanner extends ConsumerWidget {
  const _EnablePushBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(pushMessagingProvider).available) {
      return const SizedBox.shrink();
    }
    final permitted = ref.watch(pushPermissionProvider).value ?? true;
    if (permitted) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.enablePushTitle, style: theme.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.enablePushBody),
              const SizedBox(height: AppSpacing.sm),
              FilledButton.tonal(
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final granted = await enablePushNotifications(ref);
                  if (!granted) {
                    messenger.showSnackBar(
                      SnackBar(content: Text(l10n.enablePushDenied)),
                    );
                  }
                },
                child: Text(l10n.enablePush),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
