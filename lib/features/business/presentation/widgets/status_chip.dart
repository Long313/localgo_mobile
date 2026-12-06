import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../l10n/l10n.dart';

/// Status of a claim / promotion request.
class RequestStatusChip extends StatelessWidget {
  const RequestStatusChip({
    super.key,
    required this.status,
    this.running = false,
    this.awaitingPayment = false,
  });

  /// `pending` | `approved` | `rejected` | `cancelled`.
  final String status;

  /// Approved promotion currently running.
  final bool running;

  /// Approved promotion not paid yet.
  final bool awaitingPayment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (label, color) = switch (status) {
      'pending' => (l10n.statusPending, scheme.tertiary),
      'approved' when running => (l10n.statusRunning, AppColors.success),
      'approved' when awaitingPayment => (
        l10n.statusAwaitingPayment,
        scheme.tertiary,
      ),
      'approved' => (l10n.statusApproved, scheme.primary),
      'rejected' => (l10n.statusRejected, scheme.error),
      _ => (l10n.statusCancelled, scheme.outline),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.chip,
        border: Border.all(color: color),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ),
    );
  }
}
