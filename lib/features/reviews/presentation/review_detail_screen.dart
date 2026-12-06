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
import '../../../core/widgets/star_rating.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../saved/application/saved_providers.dart';
import '../../saved/data/saved_repository.dart';
import '../application/reviews_providers.dart';
import '../data/review_models.dart';
import 'report_sheet.dart';
import 'widgets/author_row.dart';
import 'widgets/owner_reply_box.dart';
import 'widgets/tag_chips.dart';

class ReviewDetailScreen extends ConsumerWidget {
  const ReviewDetailScreen({super.key, required this.reviewId});

  final String reviewId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref.watch(reviewProvider(reviewId));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review'),
        actions: [if (review.value case final r?) _ReviewMenu(review: r)],
      ),
      body: review.when(
        data: (r) => _Body(review: r),
        loading: () => const CenteredTravelLoader(),
        error: (e, _) => ErrorStateView(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(reviewProvider(reviewId)),
        ),
      ),
    );
  }
}

class _ReviewMenu extends ConsumerWidget {
  const _ReviewMenu({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final isOwner = me?.id == review.author.id;
    if (me == null) return const SizedBox.shrink();
    return PopupMenuButton<String>(
      tooltip: l10n.options,
      onSelected: (action) async {
        switch (action) {
          case 'edit':
            await context.push(AppRoutes.editReview(review.id));
            ref.invalidate(reviewProvider(review.id));
          case 'delete':
            await _confirmDelete(context, ref);
          case 'report':
            await showReportSheet(
              context,
              targetType: 'review',
              targetId: review.id,
            );
        }
      },
      itemBuilder: (_) => [
        if (isOwner) PopupMenuItem(value: 'edit', child: Text(l10n.editReview)),
        if (isOwner || me.isAdmin)
          PopupMenuItem(value: 'delete', child: Text(l10n.deleteReview)),
        if (!isOwner) PopupMenuItem(value: 'report', child: Text(l10n.report)),
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteReviewQ),
        content: Text(l10n.deleteReviewBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    try {
      await ref.read(reviewProvider(review.id).notifier).delete();
      router.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.reviewDeleted)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final comments = ref.watch(commentsProvider(review.id));
    final controller = ref.read(commentsProvider(review.id).notifier);
    return Column(
      children: [
        Expanded(
          child: PagedListView(
            state: comments,
            onRefresh: () async {
              ref.invalidate(reviewProvider(review.id));
              await controller.refresh();
            },
            onLoadMore: controller.loadMore,
            spacing: AppSpacing.md,
            skeleton: const SizedBox(height: 48),
            empty: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Text(l10n.noCommentsBeFirst, textAlign: TextAlign.center),
            ),
            header: [
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                sliver: SliverList.list(
                  children: [
                    AuthorRow(
                      author: review.author,
                      subtitle: [
                        timeAgo(review.createdAt),
                        if (review.isEdited) l10n.edited,
                      ].join(' · '),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    InkWell(
                      onTap: () =>
                          context.push(AppRoutes.placeDetail(review.place.id)),
                      child: Row(
                        children: [
                          Icon(
                            Icons.place_outlined,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Text(
                              '${review.place.name} · ${review.place.city}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.md,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StarRating(value: review.rating.toDouble(), size: 22),
                        if (review.visitedOn != null) ...[
                          Text(
                            l10n.visitedOn(formatIsoDate(review.visitedOn!)),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
                    if (review.status == 'hidden')
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child: Text(
                          l10n.reviewHiddenNotice,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ),
                    if (review.title != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      Text(review.title!, style: theme.textTheme.titleLarge),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    Text(review.content, style: theme.textTheme.bodyLarge),
                    if (review.images.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        height: 200,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: review.images.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: AppSpacing.sm),
                          itemBuilder: (_, i) => ClipRRect(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(AppRadius.md),
                            ),
                            child: AspectRatio(
                              aspectRatio: 4 / 3,
                              child: AppNetworkImage(
                                url: review.images[i].url,
                                cacheWidth: 800,
                                semanticLabel: l10n.reviewPhotoN(i + 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (review.tags.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.md),
                      TagChips(tags: review.tags),
                    ],
                    if (review.ownerReply case final reply?) ...[
                      const SizedBox(height: AppSpacing.md),
                      OwnerReplyBox(reply: reply),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    _LikeBar(review: review),
                    const Divider(height: AppSpacing.xl),
                    Text(
                      l10n.commentsCount(review.commentCount),
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
            itemBuilder: (context, comment) =>
                _CommentTile(review: review, comment: comment),
          ),
        ),
        if (review.status == 'published') _CommentInput(reviewId: review.id),
      ],
    );
  }
}

class _LikeBar extends ConsumerWidget {
  const _LikeBar({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final isOwner = me?.id == review.author.id;
    return Row(
      children: [
        IconButton(
          tooltip: review.likedByMe ? l10n.unlike : l10n.like,
          onPressed: isOwner || review.status != 'published'
              ? null
              : () async {
                  if (me == null) {
                    await context.push(AppRoutes.login);
                    return;
                  }
                  final messenger = ScaffoldMessenger.of(context);
                  try {
                    await ref
                        .read(reviewProvider(review.id).notifier)
                        .toggleLike();
                  } catch (e) {
                    messenger.showSnackBar(
                      SnackBar(content: Text(friendlyError(e))),
                    );
                  }
                },
          icon: Icon(
            review.likedByMe ? Icons.favorite : Icons.favorite_border,
            color: review.likedByMe ? AppColors.secondary : null,
          ),
        ),
        Text(l10n.likesCount(review.likeCount)),
        if (isOwner) ...[
          const SizedBox(width: AppSpacing.sm),
          Text(
            l10n.yourReviewTag,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
        const Spacer(),
        if (review.status == 'published')
          IconButton(
            tooltip: review.savedByMe ? l10n.unsaveReview : l10n.saveReview,
            icon: Icon(
              review.savedByMe ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: () async {
              if (me == null) {
                await context.push(AppRoutes.login);
                return;
              }
              final messenger = ScaffoldMessenger.of(context);
              final saved = !review.savedByMe;
              try {
                await ref
                    .read(savedRepositoryProvider)
                    .setReviewSaved(review.id, saved: saved);
                ref.read(reviewProvider(review.id).notifier).markSaved(saved);
                ref.invalidate(savedReviewsProvider);
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(content: Text(friendlyError(e))),
                );
              }
            },
          ),
      ],
    );
  }
}

class _CommentTile extends ConsumerWidget {
  const _CommentTile({required this.review, required this.comment});

  final Review review;
  final Comment comment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final canDelete = me != null && (me.id == comment.author.id || me.isAdmin);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AuthorRow(
          author: comment.author,
          subtitle: timeAgo(comment.createdAt),
          trailing: me == null
              ? null
              : PopupMenuButton<String>(
                  tooltip: l10n.commentOptions,
                  onSelected: (a) async {
                    final messenger = ScaffoldMessenger.of(context);
                    if (a == 'delete') {
                      try {
                        await ref
                            .read(commentsProvider(review.id).notifier)
                            .remove(comment.id);
                      } catch (e) {
                        messenger.showSnackBar(
                          SnackBar(content: Text(friendlyError(e))),
                        );
                      }
                    } else if (context.mounted) {
                      await showReportSheet(
                        context,
                        targetType: 'comment',
                        targetId: comment.id,
                      );
                    }
                  },
                  itemBuilder: (_) => [
                    if (canDelete)
                      PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
                    if (me.id != comment.author.id)
                      PopupMenuItem(value: 'report', child: Text(l10n.report)),
                  ],
                ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 44, top: AppSpacing.xxs),
          child: Text(comment.content),
        ),
      ],
    );
  }
}

class _CommentInput extends ConsumerStatefulWidget {
  const _CommentInput({required this.reviewId});

  final String reviewId;

  @override
  ConsumerState<_CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends ConsumerState<_CommentInput> {
  final _text = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final content = _text.text.trim();
    if (content.isEmpty) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _sending = true);
    try {
      await ref.read(commentsProvider(widget.reviewId).notifier).add(content);
      _text.clear();
      if (mounted) FocusScope.of(context).unfocus();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(currentUserProvider);
    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: me == null
            ? TextButton(
                onPressed: () => context.push(AppRoutes.login),
                child: Text(l10n.signInToComment),
              )
            : !me.emailVerified
            ? TextButton(
                onPressed: () => context.push(AppRoutes.verifyEmail),
                child: Text(l10n.verifyToComment),
              )
            : Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _text,
                      maxLength: 1000,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: l10n.writeComment,
                        counterText: '',
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.sendComment,
                    onPressed: _sending ? null : _send,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
      ),
    );
  }
}
