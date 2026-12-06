import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/format.dart';
import '../../../../l10n/l10n.dart';
import '../../data/review_models.dart';

/// The place's public answer under a review. Visually distinct from the
/// review itself; it never replaces or hides the review.
class OwnerReplyBox extends StatelessWidget {
  const OwnerReplyBox({super.key, required this.reply, this.maxLines});

  final OwnerReply reply;

  /// Collapse long replies in lists; null shows everything.
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      container: true,
      label: l10n.ownerReply,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
          border: Border(
            left: BorderSide(color: theme.colorScheme.primary, width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.storefront_outlined,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.ownerReply,
                    style: theme.textTheme.labelLarge,
                  ),
                ),
                Text(
                  timeAgo(reply.updatedAt),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              reply.content,
              maxLines: maxLines,
              overflow: maxLines == null ? null : TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
