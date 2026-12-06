import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../reviews/data/review_models.dart';
import '../../reviews/presentation/report_sheet.dart';
import '../../reviews/presentation/widgets/review_card.dart';
import '../application/business_providers.dart';

/// Review inbox of a managed place. The business can reply (one public reply
/// per review) or report a review — never hide or delete it.
class BusinessReviewsScreen extends ConsumerStatefulWidget {
  const BusinessReviewsScreen({super.key, required this.placeId});

  final String placeId;

  @override
  ConsumerState<BusinessReviewsScreen> createState() =>
      _BusinessReviewsScreenState();
}

class _BusinessReviewsScreenState extends ConsumerState<BusinessReviewsScreen> {
  bool _unrepliedOnly = true;

  @override
  Widget build(BuildContext context) {
    final key = (widget.placeId, _unrepliedOnly);
    final ctl = ref.read(businessReviewsProvider(key).notifier);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.replyToReviews)),
      body: PagedListView<Review>(
        state: ref.watch(businessReviewsProvider(key)),
        onRefresh: ctl.refresh,
        onLoadMore: ctl.loadMore,
        skeleton: const ReviewCardSkeleton(),
        header: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.md,
              AppSpacing.screenPadding,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: Wrap(
                spacing: AppSpacing.sm,
                children: [
                  ChoiceChip(
                    label: Text(l10n.unanswered),
                    selected: _unrepliedOnly,
                    onSelected: (_) => setState(() => _unrepliedOnly = true),
                  ),
                  ChoiceChip(
                    label: Text(l10n.all),
                    selected: !_unrepliedOnly,
                    onSelected: (_) => setState(() => _unrepliedOnly = false),
                  ),
                ],
              ),
            ),
          ),
        ],
        empty: EmptyStateView(
          icon: Icons.mark_chat_read_outlined,
          title: _unrepliedOnly ? l10n.allReviewsAnswered : l10n.noReviewsYet,
          message: _unrepliedOnly
              ? l10n.newReviewsToAnswerAppearHere
              : l10n.guestReviewsAppearHere,
        ),
        itemBuilder: (context, r) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ReviewCard(review: r, showPlace: false),
            _ReplyActions(review: r, controller: ctl),
          ],
        ),
      ),
    );
  }
}

class _ReplyActions extends StatelessWidget {
  const _ReplyActions({required this.review, required this.controller});

  final Review review;
  final BusinessReviewsController controller;

  @override
  Widget build(BuildContext context) {
    final hasReply = review.ownerReply != null;
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: AppSpacing.xs,
      children: [
        TextButton.icon(
          icon: const Icon(Icons.flag_outlined, size: 18),
          label: Text(l10n.report),
          onPressed: () => showReportSheet(
            context,
            targetType: 'review',
            targetId: review.id,
          ),
        ),
        if (hasReply)
          TextButton(
            onPressed: () => _delete(context),
            child: Text(l10n.deleteReply),
          ),
        FilledButton.tonalIcon(
          icon: Icon(hasReply ? Icons.edit_outlined : Icons.reply, size: 18),
          label: Text(hasReply ? l10n.editReply : l10n.reply),
          onPressed: () => _edit(context),
        ),
      ],
    );
  }

  Future<void> _edit(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final content = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReplySheet(initial: review.ownerReply?.content ?? ''),
    );
    if (content == null) return;
    try {
      await controller.reply(review.id, content);
      messenger.showSnackBar(SnackBar(content: Text(l10n.replyPosted)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  Future<void> _delete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteReplyQ),
        content: Text(l10n.guestReviewKept),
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
    try {
      await controller.deleteReply(review.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _ReplySheet extends StatefulWidget {
  const _ReplySheet({required this.initial});

  final String initial;

  @override
  State<_ReplySheet> createState() => _ReplySheetState();
}

class _ReplySheetState extends State<_ReplySheet> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        0,
        AppSpacing.screenPadding,
        MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.publicReply,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.publicReplyHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _text,
            autofocus: true,
            maxLines: 5,
            minLines: 3,
            maxLength: 1000,
            decoration: InputDecoration(hintText: l10n.replyPlaceholder),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: AppSpacing.sm),
          FilledButton(
            onPressed: _text.text.trim().isEmpty
                ? null
                : () => Navigator.pop(context, _text.text.trim()),
            child: Text(l10n.postReply),
          ),
        ],
      ),
    );
  }
}
