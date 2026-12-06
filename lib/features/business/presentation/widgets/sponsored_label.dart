import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../l10n/l10n.dart';

/// "Được tài trợ" badge. Every sponsored slot must show it.
class SponsoredLabel extends StatelessWidget {
  const SponsoredLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: l10n.sponsoredContent,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.sponsored,
          borderRadius: AppRadius.chip,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xxs,
          ),
          child: Text(
            l10n.sponsored,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
