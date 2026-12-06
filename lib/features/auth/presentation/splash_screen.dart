import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';

/// Shown while the stored session is restored. The router leaves this screen
/// automatically once [authControllerProvider] has a value.
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final theme = Theme.of(context);
    return Scaffold(
      body: auth.hasError
          ? ErrorStateView(
              message: friendlyError(auth.error!),
              onRetry: () => ref.read(authControllerProvider.notifier).retry(),
            )
          : Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LocalGoWordmark(logoSize: 120),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.tagline,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  const TravelLoader(size: 88),
                ],
              ),
            ),
    );
  }
}
